part of 'shopping_cart_bloc.dart';

sealed class ShoppingCartEvent extends Equatable {
  const ShoppingCartEvent();

  @override
  List<Object> get props => [];
}

final class CartInitEvent extends ShoppingCartEvent {
  final bool isRefreshing;

  const CartInitEvent({this.isRefreshing = false});
}

final class AddToCArtEvent extends ShoppingCartEvent {
  final int productId;
  const AddToCArtEvent({required this.productId});

  @override
  List<Object> get props => [productId];
}

final class RemoveFromCartEvent extends ShoppingCartEvent {
  final int cartItemId;

  const RemoveFromCartEvent({required this.cartItemId});

  @override
  List<Object> get props => [cartItemId];
}

final class DecreaseButtonEvent extends ShoppingCartEvent {
  final int cartItemId;
  const DecreaseButtonEvent({required this.cartItemId});

  @override
  List<Object> get props => [cartItemId];
}

final class IncreaseButtonEvent extends ShoppingCartEvent {
  final int cartItemId;
  const IncreaseButtonEvent({required this.cartItemId});

  @override
  List<Object> get props => [cartItemId];
}

final class CountItemsEvent extends ShoppingCartEvent {}

final class CartAuthInfoChange extends ShoppingCartEvent {
  final AuthInfo? authInfo;

  const CartAuthInfoChange({required this.authInfo});
}
