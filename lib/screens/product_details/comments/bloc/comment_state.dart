part of 'comment_bloc.dart';

sealed class CommentState extends Equatable {
  const CommentState();

  @override
  List<Object> get props => [];
}

final class CommentLoading extends CommentState {}

final class CommentInitial extends CommentState {}

final class CommentListLoaded extends CommentState {
  final List<ProductComments> comments;

  const CommentListLoaded({required this.comments});
  @override
  List<Object> get props => [comments];
}

final class CommentAdded extends CommentState {
  final ProductComments comment;

  const CommentAdded({required this.comment});
  @override
  List<Object> get props => [comment];
}

final class CommentError extends CommentState {
  final String message;

  const CommentError({required this.message});
  @override
  List<Object> get props => [message];
}
