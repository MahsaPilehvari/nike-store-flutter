import 'package:flutter/material.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart';

class CartBadge extends StatelessWidget {
  final int value;
  const CartBadge({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: value > 0,
      child: Container(
        width: 16,
        height: 16,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
        child: Text(
          makeNumbersPn(value.toString()),
          style: AppTextStyle.caption.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
