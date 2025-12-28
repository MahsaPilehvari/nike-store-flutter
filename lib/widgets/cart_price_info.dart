import 'package:flutter/material.dart';
import 'package:nike_store/resources/extensions.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart';

class CartPriceInfo extends StatelessWidget {
  final int payablePrice;
  final int totalPrice;
  final int shippingCost;
  const CartPriceInfo({
    super.key,
    required this.payablePrice,
    required this.totalPrice,
    required this.shippingCost,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
          child: Text(
            "جزییات خرید",
            style: AppTextStyle.title.copyWith(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ),
        SizedBox(height: 4),
        Container(
          margin: EdgeInsets.all(2),
          padding: EdgeInsets.fromLTRB(12, 30, 12, 30),

          width: size.width,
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("مبلغ کل خرید", style: AppTextStyle.title),
                  RichText(
                    text: TextSpan(
                      text: makeNumbersPn(
                        totalPrice.separateWithColon.toString(),
                      ),
                      style: AppTextStyle.title.copyWith(color: Colors.grey),
                      children: [
                        TextSpan(text: ' تومان', style: AppTextStyle.caption),
                      ],
                    ),
                  ),
                ],
              ),
              Divider(),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("هزینه ارسال", style: AppTextStyle.title),
                  Text(
                    shippingCost > 0
                        ? makeNumbersPn(
                            shippingCost.separateWithColon.toString(),
                          ).addLable
                        : "رایگان",
                    style: AppTextStyle.title,
                  ),
                ],
              ),
              Divider(),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("مبلغ قابل پرداخت ", style: AppTextStyle.title),
                  RichText(
                    text: TextSpan(
                      text: makeNumbersPn(
                        payablePrice.separateWithColon.toString(),
                      ),
                      style: AppTextStyle.title,
                      children: [
                        TextSpan(
                          text: ' تومان',
                          style: AppTextStyle.caption.copyWith(
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
