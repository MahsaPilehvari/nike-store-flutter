import 'package:flutter/material.dart';
import 'package:nike_store/resources/app_colors.dart';

class CustomizedAppBar extends StatelessWidget implements PreferredSize {
  final Size size;

  @override
  final Widget child;
  const CustomizedAppBar({super.key, required this.size, required this.child});

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.appBarColor,
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 198, 196, 196),
              offset: Offset(0, 4),
              blurRadius: 4,
            ),
          ],
        ),
        child: child,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(size.height * 0.1);
}
