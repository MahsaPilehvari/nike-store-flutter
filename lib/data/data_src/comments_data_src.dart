import 'package:dio/dio.dart';
import 'package:nike_store/data/endpoints.dart';
import 'package:nike_store/data/model/product_comments.dart';
import 'package:nike_store/utilities/http_response_validator.dart';

abstract class ICommentsDataSrc {
  Future<List<ProductComments>> getComments({required int productId});
  Future<ProductComments> addComments(
    String title,
    String content,
    int productId,
  );
}

class CommentsRemoteDataSrc implements ICommentsDataSrc {
  final Dio httpClient;

  CommentsRemoteDataSrc({required this.httpClient});

  @override
  Future<List<ProductComments>> getComments({required int productId}) async {
    final List<ProductComments> comments = [];
    final response = await httpClient.get(
      EndPoints.getCommentsUrl + productId.toString(),
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    for (var element in response.data) {
      comments.add(ProductComments.fromJson(element));
    }
    return comments;
  }

  @override
  Future<ProductComments> addComments(
    String title,
    String content,
    int productId,
  ) async {
    final response = await httpClient.post(
      EndPoints.addCommentUrl,
      data: {"title": title, "content": content, "product_id": productId},
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    return ProductComments.fromJson(response.data);
  }
}
