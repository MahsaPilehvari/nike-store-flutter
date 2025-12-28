import 'package:dio/dio.dart';
import 'package:nike_store/data/endpoints.dart';
import 'package:nike_store/data/model/cart_list.dart';
import 'package:nike_store/data/model/cart_item.dart';
import 'package:nike_store/utilities/http_response_validator.dart';

abstract class ICartDataSrc {
  Future<CartList> getCartList();
  Future<Item> addToCart(int productId);
  Future<Item> changeCount(int cartItemId, int count);
  Future<void> removeFromCart(int cartItemId);
  Future<int> countcartItems();
}

class CartRemoteDataSrc implements ICartDataSrc {
  Dio httpClient;
  CartRemoteDataSrc(this.httpClient);

  @override
  Future<CartList> getCartList() async {
    final response = await httpClient.get(EndPoints.getCartListUrl);
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);

    return CartList.fromJson(response.data);
  }

  @override
  Future<Item> addToCart(int productId) async {
    final response = await httpClient.post(
      EndPoints.addToCartUrl,
      data: {"product_id": productId},
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    return Item.fromJson(response.data);
  }

  @override
  Future<Item> changeCount(int cartItemId, int count) async {
    final response = await httpClient.post(
      EndPoints.changeCountUrl,
      data: {"cart_item_id": cartItemId, "count": count},
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    return Item.fromJson(response.data);
  }

  @override
  Future<void> removeFromCart(int cartItemId) async {
    final response = await httpClient.post(
      EndPoints.removeFromCartUrl,
      data: {"cart_item_id": cartItemId},
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
  }

  @override
  Future<int> countcartItems() async {
    final response = await httpClient.get(EndPoints.countCartItemsUrl);
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    return response.data['count'];
  }
}
