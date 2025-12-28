part of 'shopping_cart_bloc.dart';

sealed class ShoppingCartState {
  const ShoppingCartState();
}

final class CartInitialState extends ShoppingCartState {}

final class CartLoadingState extends ShoppingCartState {}

final class AuthRequiredState extends ShoppingCartState {}

final class CartLoadedState extends ShoppingCartState {
  final CartList cartList;
  const CartLoadedState({required this.cartList});
}

final class CartErrorState extends ShoppingCartState {
  final String message;
  const CartErrorState({required this.message});
}

final class ItemAddedState extends ShoppingCartState {
  final Item cartItem;
  const ItemAddedState({required this.cartItem});
}

final class ItemRemovedState extends ShoppingCartState {
  final Item cartItem;
  const ItemRemovedState({required this.cartItem});
}

final class ChangedCountState extends ShoppingCartState {
  final Item cartItem;
  const ChangedCountState({required this.cartItem});
}

final class CountedItemsState extends ShoppingCartState {}
