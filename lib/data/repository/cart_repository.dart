import 'package:flutter/foundation.dart';
import 'package:nike_store/data/config/remote_config.dart';
import 'package:nike_store/data/data_src/cart_data_src.dart';
import 'package:nike_store/data/model/cart_list.dart';
import 'package:nike_store/data/model/cart_item.dart';

abstract class ICartRepository {
  Future<CartList> getCartList();
  Future<Item> addToCart(int productId);
  Future<Item> changeCount(int cartItemId, int count);
  Future<void> removeFromCart(int cartItemId);
  Future<int> countcartItems();
}

class CartRepository implements ICartRepository {
  static final ValueNotifier<int> cartItemsValueNotifier = ValueNotifier(0);
  final ICartDataSrc _iCartDataSrc;
  CartRepository(this._iCartDataSrc);

  @override
  Future<CartList> getCartList() => _iCartDataSrc.getCartList();

  @override
  Future<Item> addToCart(int productId) => _iCartDataSrc.addToCart(productId);

  @override
  Future<Item> changeCount(int cartItemId, int count) =>
      _iCartDataSrc.changeCount(cartItemId, count);

  @override
  Future<int> countcartItems() async {
    final count = await _iCartDataSrc.countcartItems();

    cartItemsValueNotifier.value = count;
    return count;
  }

  @override
  Future<void> removeFromCart(int cartItemId) =>
      _iCartDataSrc.removeFromCart(cartItemId);
}

final CartRepository cartRepository = CartRepository(
  CartRemoteDataSrc(DioManager.dio),
);
