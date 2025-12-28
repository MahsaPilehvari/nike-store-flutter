import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nike_store/resources/text_style.dart';

class AppTextField extends StatelessWidget {
  final String label;
  final TextInputType keyboardType;
  final TextStyle style;
  final Widget icon;
  final bool obscureText;
  final TextEditingController controller;
  final double height;
  final double width;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  const AppTextField({
    super.key,
    required this.label,
    required this.width,
    required this.height,
    required this.controller,
    required this.keyboardType,
    required this.style,
    this.icon = const SizedBox(),
    this.obscureText = false,
    this.validator,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextFormField(
        inputFormatters: inputFormatters,
        validator: validator,
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: style,
        decoration: InputDecoration(
          suffixIcon: icon,
          label: Text(
            label,
            style: AppTextStyle.subTitle.copyWith(
              color: const Color.fromARGB(255, 172, 171, 171),
            ),
          ),
        ),
      ),
    );
  }
}
