import 'package:dio/dio.dart';
import 'package:nike_store/data/data_src/product_data_src.dart';
import 'package:nike_store/data/model/product.dart';

abstract class IProductRepository {
  Future<List<Product>> getAll(int sort);
  Future<List<Product>> getBySearch(String searchTerm);
}

class ProductRepository implements IProductRepository {
  final IProductDataSrc _iProductDataSrc;

  ProductRepository(this._iProductDataSrc);
  @override
  Future<List<Product>> getAll(int sort) => _iProductDataSrc.getBySort(sort);

  @override
  Future<List<Product>> getBySearch(String searchTerm) =>
      _iProductDataSrc.getBySearch(searchTerm);
}

final productRepository = ProductRepository(
  ProductRemoteDataSrc(httpClient: Dio()),
);
