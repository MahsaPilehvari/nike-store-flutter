import 'package:flutter/cupertino.dart';
import 'package:nike_store/resources/text_style.dart';

class EmptyWidget extends StatelessWidget {
  final String message;
  final Widget image;
  final Widget? callToAction;
  const EmptyWidget({
    super.key,
    required this.message,
    required this.image,
    this.callToAction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        image,
        SizedBox(height: 10),
        Text(message, style: AppTextStyle.subTitle),
        SizedBox(height: 10),
        if (callToAction != null) callToAction!,
      ],
    );
  }
}
