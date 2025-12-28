import 'package:flutter/material.dart';
import 'package:nike_store/gen/fonts.gen.dart';
import 'package:nike_store/resources/app_colors.dart';

class AppTextStyle {
  AppTextStyle._();

  static const TextStyle title = TextStyle(
    fontFamily: FontFamily.iranYekan,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
  );
  static const TextStyle subTitle = TextStyle(
    fontFamily: FontFamily.iranYekan,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static const TextStyle body = TextStyle(
    fontFamily: FontFamily.iranYekan,
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: AppColors.primaryText,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: FontFamily.iranYekan,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: Colors.grey,
  );
}
