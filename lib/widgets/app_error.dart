import 'package:flutter/material.dart';

class AppError extends StatelessWidget {
  final String error;
  final Function() onPressed;
  const AppError({super.key, required this.error, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(error),
        ElevatedButton(onPressed: onPressed, child: Text("تلاش دوباره")),
      ],
    );
  }
}
