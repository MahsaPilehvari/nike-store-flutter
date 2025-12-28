import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nike_store/data/model/product_comments.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/data/repository/comments_repository.dart';
import 'package:nike_store/utilities/error_handler.dart';
part 'comment_event.dart';
part 'comment_state.dart';

class CommentBloc extends Bloc<CommentEvent, CommentState> {
  final ICommentsRepository _iCommentsRepository;
  final int productId;
  CommentBloc(this._iCommentsRepository, this.productId)
    : super(CommentInitial()) {
    on<CommentEvent>((event, emit) async {
      try {
        if (event is LoadCommentList) {
          emit(CommentLoading());
          final comments = await _iCommentsRepository.getComments(
            productId: productId,
          );
          emit(CommentListLoaded(comments: comments));
        } else if (event is AddComment) {
          if (AuthRepository.authValueNotifier.value == null) {
            emit(
              CommentError(message: "برای ثبت نظر وارد حساب کاربری خود شوید."),
            );
          } else {
            if (event.title.isNotEmpty && event.content.isNotEmpty) {
              List<ProductComments> currentComments = [];
              if (state is CommentListLoaded) {
                currentComments = (state as CommentListLoaded).comments;
              }
              emit(CommentLoading());
              final newComment = await _iCommentsRepository.addComments(
                event.title,
                event.content,
                productId,
              );
              newComment.isPending = true;
              final updatedCommentsList = List<ProductComments>.from(
                currentComments,
              )..insert(0, newComment);
              emit(CommentAdded(comment: newComment));
              emit(CommentListLoaded(comments: updatedCommentsList));
            } else {
              emit(CommentError(message: "لطفا فیلدهای خالی را پر کنید "));
            }
          }
        }
      } catch (e) {
        String errorMessage = ErrorHandler.extractMessage(e);
        emit(CommentError(message: errorMessage));
      }
    });
  }
}
