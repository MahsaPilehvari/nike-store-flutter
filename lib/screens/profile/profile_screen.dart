import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/data/repository/cart_repository.dart';
import 'package:nike_store/gen/assets.gen.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/authentication/authentication_screen.dart';
import 'package:nike_store/screens/favorites/favorites_screen.dart';
import 'package:nike_store/screens/order_history/order_history_screen.dart';
import 'package:nike_store/widgets/customized_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: CustomizedAppBar(
          size: size,
          child: Center(child: Text("پروفایل", style: AppTextStyle.title)),
        ),
        body: ValueListenableBuilder(
          valueListenable: AuthRepository.authValueNotifier,
          builder: (context, value, child) {
            final isSignIn = value != null && value.accessToken!.isNotEmpty;
            return Column(
              children: [
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: size.width / 6,
                        height: size.width / 6,
                        margin: EdgeInsets.only(top: 16, bottom: 16),
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1,
                            color: AppColors.dividerColor,
                          ),
                        ),
                        child: Image.asset(Assets.images.nikeLogo.path),
                      ),
                      Text(
                        isSignIn ? value.email! : "کاربر مهمان",
                        style: AppTextStyle.subTitle,
                      ),
                    ],
                  ),
                ),
                Divider(height: 40, color: AppColors.dividerColor),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => FavoritesListScreen(),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(CupertinoIcons.heart),
                        SizedBox(width: 8),
                        Text("لیست علاقه مندی ها", style: AppTextStyle.title),
                      ],
                    ),
                  ),
                ),
                Divider(height: 40, color: AppColors.dividerColor),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => OrderHistoryScreen(),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(CupertinoIcons.cart),
                        SizedBox(width: 8),
                        Text(" سوابق سفارش", style: AppTextStyle.title),
                      ],
                    ),
                  ),
                ),
                Divider(height: 40, color: AppColors.dividerColor),

                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: InkWell(
                    onTap: () {
                      if (isSignIn) {
                        showDialog(
                          useRootNavigator: true,
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              actionsAlignment: MainAxisAlignment.spaceAround,
                              backgroundColor: AppColors.onAuthBackground,
                              title: Text(
                                "آیا میخواهید از حساب کاربری خود خارج شوید؟",
                                style: AppTextStyle.body,
                                textDirection: TextDirection.rtl,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    CartRepository
                                            .cartItemsValueNotifier
                                            .value =
                                        0;
                                    authRepository.logOut();
                                  },
                                  child: Text("بله"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: Text("خیر"),
                                ),
                              ],
                            );
                          },
                        );
                      } else {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder: (context) => AuthenticationScreen(),
                          ),
                        );
                      }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(CupertinoIcons.arrow_right_square),
                        SizedBox(width: 8),
                        Text(
                          isSignIn
                              ? "خروج از حساب کاربری"
                              : "ورود به حساب کاربری",
                          style: AppTextStyle.title,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
