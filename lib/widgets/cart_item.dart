import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/model/cart_list.dart';
import 'package:nike_store/resources/extensions.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart' show AppTextStyle;
import 'package:nike_store/screens/shopping_cart/bloc/shopping_cart_bloc.dart';

class CartItem extends StatelessWidget {
  final Size size;
  final CartItems cartItem;

  const CartItem({super.key, required this.size, required this.cartItem});
  @override
  Widget build(BuildContext context) {
    final int totalOriginalPrice = cartItem.product.price * cartItem.count;
    final int totalFinalPrice = cartItem.product.finalPrice * cartItem.count;
    return Container(
      margin: EdgeInsets.all(2),
      padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 209, 205, 205),
            blurRadius: 10,
          ),
        ],
        borderRadius: BorderRadius.circular(3),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                height: size.width / 4,
                width: size.width / 4,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.network(cartItem.product.image),
                ),
              ),
              SizedBox(width: 24),
              Text(cartItem.product.title, style: AppTextStyle.title),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text("تعداد", style: AppTextStyle.caption),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          context.read<ShoppingCartBloc>().add(
                            IncreaseButtonEvent(
                              cartItemId: cartItem.cartItemId,
                            ),
                          );
                        },
                        icon: Icon(size: 20, CupertinoIcons.plus_rectangle),
                      ),

                      cartItem.changeCountButtonLoading
                          ? CupertinoActivityIndicator()
                          : Text(makeNumbersPn(cartItem.count.toString())),
                      IconButton(
                        onPressed: () {
                          if (cartItem.count > 1) {
                            context.read<ShoppingCartBloc>().add(
                              DecreaseButtonEvent(
                                cartItemId: cartItem.cartItemId,
                              ),
                            );
                          }
                        },
                        icon: Icon(size: 20, CupertinoIcons.minus_rectangle),
                      ),
                    ],
                  ),
                ],
              ),

              Column(
                children: [
                  Text(
                    makeNumbersPn(
                      totalOriginalPrice.separateWithColon.toString(),
                    ).addLable,
                    style: AppTextStyle.caption.copyWith(
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    makeNumbersPn(
                      totalFinalPrice.separateWithColon.toString(),
                    ).addLable,
                    style: AppTextStyle.caption.copyWith(color: Colors.black),
                  ),
                ],
              ),
            ],
          ),
          Divider(height: 1),
          Center(
            child: cartItem.deleteButtonLoading
                ? SizedBox(
                    height: 48,
                    child: Center(child: CupertinoActivityIndicator()),
                  )
                : TextButton(
                    onPressed: () {
                      context.read<ShoppingCartBloc>().add(
                        RemoveFromCartEvent(cartItemId: cartItem.cartItemId),
                      );
                    },
                    child: Text(
                      "حذف از سبد خرید",
                      style: AppTextStyle.subTitle.copyWith(color: Colors.blue),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
