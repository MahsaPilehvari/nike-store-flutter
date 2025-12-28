import 'package:nike_store/data/config/remote_config.dart';
import 'package:nike_store/data/data_src/comments_data_src.dart';
import 'package:nike_store/data/model/product_comments.dart';

abstract class ICommentsRepository {
  Future<List<ProductComments>> getComments({required int productId});
  Future<ProductComments> addComments(
    String title,
    String content,
    int productId,
  );
}

class CommentsRepository implements ICommentsRepository {
  final ICommentsDataSrc _iCommentDataSrc;

  CommentsRepository({required ICommentsDataSrc iCommentDataSrc})
    : _iCommentDataSrc = iCommentDataSrc;
  @override
  Future<List<ProductComments>> getComments({required int productId}) =>
      _iCommentDataSrc.getComments(productId: productId);

  @override
  Future<ProductComments> addComments(
    String title,
    String content,
    int productId,
  ) => _iCommentDataSrc.addComments(title, content, productId);
}

CommentsRepository commentsRepository = CommentsRepository(
  iCommentDataSrc: CommentsRemoteDataSrc(httpClient: DioManager.dio),
);
