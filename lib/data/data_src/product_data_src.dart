import 'package:nike_store/data/endpoints.dart';
import 'package:nike_store/data/model/product.dart';
import 'package:dio/dio.dart';
import 'package:nike_store/utilities/http_response_validator.dart';

abstract class IProductDataSrc {
  Future<List<Product>> getBySort(int sort);
  Future<List<Product>> getBySearch(String searchTerm);
}

class ProductRemoteDataSrc implements IProductDataSrc {
  final Dio httpClient;

  ProductRemoteDataSrc({required this.httpClient});

  @override
  Future<List<Product>> getBySort(int sort) async {
    final List<Product> productList = [];

    final response = await httpClient.get(
      EndPoints.getBySortUrl + sort.toString(),
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);

    for (var element in response.data as List) {
      productList.add(Product.fromJson(element));
    }

    return productList;
  }

  @override
  Future<List<Product>> getBySearch(String searchTerm) async {
    final List<Product> productList = [];

    final response = await httpClient
        .get(EndPoints.getBySearchUrl + searchTerm)
        .timeout(const Duration(seconds: 5));

    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);

    if (response.data is List) {
      for (var element in response.data) {
        productList.add(Product.fromJson(element));
      }
    } else {
      throw Exception("Unexpected response format: ${response.data}");
    }

    return productList;
  }
}
