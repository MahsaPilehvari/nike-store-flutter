import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nike_store/data/model/auth_info.dart';
import 'package:nike_store/data/model/cart_list.dart';
import 'package:nike_store/data/model/cart_item.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/data/repository/cart_repository.dart';
import 'package:nike_store/utilities/error_handler.dart';

part 'shopping_cart_event.dart';
part 'shopping_cart_state.dart';

class ShoppingCartBloc extends Bloc<ShoppingCartEvent, ShoppingCartState> {
  final ICartRepository _iCartRepository;

  ShoppingCartBloc(this._iCartRepository) : super(CartInitialState()) {
    on<ShoppingCartEvent>((event, emit) async {
      try {
        if (event is AddToCArtEvent) {
          emit(CartLoadingState());
          final cartItem = await _iCartRepository.addToCart(event.productId);

          await _iCartRepository.countcartItems();
          emit(ItemAddedState(cartItem: cartItem));
        } else if (event is CartInitEvent) {
          if (AuthRepository.authValueNotifier.value == null) {
            emit(AuthRequiredState());
          } else {
            if (!event.isRefreshing) {
              emit(CartLoadingState());
            }

            final cartList = await _iCartRepository.getCartList();
            emit(CartLoadedState(cartList: cartList));
          }
        } else if (event is CartAuthInfoChange) {
          if (event.authInfo == null || event.authInfo!.accessToken!.isEmpty) {
            emit(AuthRequiredState());
          } else {
            if (state is AuthRequiredState) {
              emit(CartLoadingState());
              final cartList = await _iCartRepository.getCartList();
              emit(CartLoadedState(cartList: cartList));
            }
          }
        } else if (event is RemoveFromCartEvent) {
          if (state is CartLoadedState) {
            final successState = state as CartLoadedState;
            final index = successState.cartList.cartItems.indexWhere(
              (element) => element.cartItemId == event.cartItemId,
            );

            successState.cartList.cartItems[index].deleteButtonLoading = true;
            emit(CartLoadedState(cartList: successState.cartList));
          }
          await Future.delayed(Duration(seconds: 1));
          await _iCartRepository.removeFromCart(event.cartItemId);
          await _iCartRepository.countcartItems();
          if (state is CartLoadedState) {
            final successState = state as CartLoadedState;
            successState.cartList.cartItems.removeWhere(
              (element) => element.cartItemId == event.cartItemId,
            );

            emit(calculatePriceInfo(successState.cartList));
          }
        } else if (event is IncreaseButtonEvent ||
            event is DecreaseButtonEvent) {
          int cartItemId = 0;
          if (event is IncreaseButtonEvent) {
            cartItemId = event.cartItemId;
          } else if (event is DecreaseButtonEvent) {
            cartItemId = event.cartItemId;
          }

          if (state is CartLoadedState) {
            final successState = state as CartLoadedState;
            final index = successState.cartList.cartItems.indexWhere(
              (element) => element.cartItemId == cartItemId,
            );

            successState.cartList.cartItems[index].changeCountButtonLoading =
                true;
            emit(CartLoadedState(cartList: successState.cartList));

            await Future.delayed(Duration(seconds: 1));
            final newCount = event is IncreaseButtonEvent
                ? ++successState.cartList.cartItems[index].count
                : --successState.cartList.cartItems[index].count;
            await _iCartRepository.changeCount(cartItemId, newCount);
            await _iCartRepository.countcartItems();
            successState.cartList.cartItems.firstWhere(
                (element) => element.cartItemId == cartItemId,
              )
              ..count = newCount
              ..changeCountButtonLoading = false;

            emit(calculatePriceInfo(successState.cartList));
          }
        }
      } catch (e) {
        String errorMessage = ErrorHandler.extractMessage(e);
        emit(CartErrorState(message: errorMessage));
      }
    });
  }
}

CartLoadedState calculatePriceInfo(CartList cartList) {
  int totalPrice = 0;
  int payablePrice = 0;
  int shippingCost = 0;

  cartList.cartItems.forEach((element) {
    totalPrice += element.product.price * element.count;
    payablePrice += element.product.finalPrice * element.count;
  });
  shippingCost = payablePrice >= 2000000 ? 0 : 50000;

  cartList.totalPrice = totalPrice;
  cartList.payablePrice = payablePrice;
  cartList.shippingCost = shippingCost;

  return CartLoadedState(cartList: cartList);
}
