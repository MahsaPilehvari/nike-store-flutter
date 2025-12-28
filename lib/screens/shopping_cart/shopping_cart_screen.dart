import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/gen/assets.gen.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/authentication/authentication_screen.dart';
import 'package:nike_store/screens/shipping/shipping_screen.dart';
import 'package:nike_store/screens/shopping_cart/bloc/shopping_cart_bloc.dart';
import 'package:nike_store/widgets/cart_item.dart';
import 'package:nike_store/widgets/cart_price_info.dart';
import 'package:nike_store/widgets/customized_app_bar.dart';
import 'package:nike_store/widgets/empty_widget.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  final RefreshController _refreshController = RefreshController();
  StreamSubscription? stateStreamSubscription;

  @override
  void initState() {
    AuthRepository.authValueNotifier.addListener(authValueNotifierListener);
    BlocProvider.of<ShoppingCartBloc>(context).add(CartInitEvent());
    stateStreamSubscription = BlocProvider.of<ShoppingCartBloc>(context).stream
        .listen((state) {
          if (_refreshController.isRefresh) {
            if (state is CartLoadedState) {
              _refreshController.refreshCompleted();
            } else if (state is CartErrorState || state is AuthRequiredState) {
              _refreshController.refreshFailed();
            }
          }
        });
    super.initState();
  }

  void authValueNotifierListener() {
    context.read<ShoppingCartBloc>().add(
      CartAuthInfoChange(authInfo: AuthRepository.authValueNotifier.value),
    );
  }

  @override
  void dispose() {
    super.dispose();
    AuthRepository.authValueNotifier.removeListener(authValueNotifierListener);
    stateStreamSubscription?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 251, 241, 241),
        appBar: CustomizedAppBar(
          size: size,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("سبد خرید", style: AppTextStyle.title),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: BlocBuilder<ShoppingCartBloc, ShoppingCartState>(
          builder: (context, state) {
            if (state is CartLoadedState &&
                state.cartList.cartItems.isNotEmpty) {
              return SizedBox(
                width: size.width * 0.8,
                height: size.height * .07,
                child: FloatingActionButton.extended(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(60),
                  ),
                  backgroundColor: const Color.fromARGB(255, 36, 34, 34),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ShippingScreen(
                          payablePrice: state.cartList.payablePrice,
                          totalPrice: state.cartList.totalPrice,
                          shippingCost: state.cartList.shippingCost,
                        ),
                      ),
                    );
                  },

                  label: Text(
                    "پرداخت",
                    style: AppTextStyle.title.copyWith(color: Colors.white),
                  ),
                ),
              );
            }
            return Container();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 60),
          child: BlocBuilder<ShoppingCartBloc, ShoppingCartState>(
            builder: (context, state) {
              if (state is CartLoadedState) {
                if (state.cartList.cartItems.isNotEmpty) {
                  return SmartRefresher(
                    controller: _refreshController,
                    header: ClassicHeader(
                      completeText: "با موفقیت به روزرسانی شد",
                      refreshingText: "در حال بروزرسانی",
                      idleText: "عملیات بروزرسانی ",

                      releaseText: "رها کنید!",
                      failedText: "خطا در بروز رسانی",
                      spacing: 2,
                      completeIcon: Icon(
                        CupertinoIcons.check_mark_circled,
                        color: Colors.grey,
                        size: 20,
                      ),
                    ),
                    onRefresh: () {
                      context.read<ShoppingCartBloc>().add(
                        CartInitEvent(isRefreshing: true),
                      );
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.only(bottom: 80),
                      itemCount: state.cartList.cartItems.length + 1,
                      scrollDirection: Axis.vertical,

                      itemBuilder: (context, index) {
                        if (index < state.cartList.cartItems.length) {
                          final cartItem = state.cartList.cartItems[index];
                          return CartItem(size: size, cartItem: cartItem);
                        } else {
                          return CartPriceInfo(
                            payablePrice: state.cartList.payablePrice,
                            totalPrice: state.cartList.totalPrice,
                            shippingCost: state.cartList.shippingCost,
                          );
                        }
                      },
                    ),
                  );
                } else {
                  return Expanded(
                    child: SmartRefresher(
                      controller: _refreshController,
                      header: WaterDropHeader(),
                      onRefresh: () {
                        context.read<ShoppingCartBloc>().add(
                          CartInitEvent(isRefreshing: true),
                        );
                      },
                      enablePullDown: true,
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Center(
                          child: EmptyWidget(
                            message: "کالایی در سبد خرید شما وجود ندارد!",
                            image: SvgPicture.asset(
                              Assets.images.emptyCart,
                              width: size.width / 3,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }
              } else if (state is CartLoadingState ||
                  state is CartInitialState) {
                return SizedBox(
                  height: size.height * .3,
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (state is CartErrorState) {
                return SizedBox(
                  height: size.height * .3,
                  child: Column(
                    children: [
                      Text("خطا در بارگذاری لیست خرید"),
                      ElevatedButton(
                        onPressed: () {
                          context.read<ShoppingCartBloc>().add(CartInitEvent());
                        },
                        child: Text("تلاش مجدد"),
                      ),
                    ],
                  ),
                );
              } else if (state is AuthRequiredState) {
                return SizedBox(
                  width: size.width,

                  child: Center(
                    child: EmptyWidget(
                      message: "لطفا وارد حساب کاربری خود شوید.",
                      image: SvgPicture.asset(
                        Assets.images.authRequired,
                        width: size.width / 4,
                      ),
                      callToAction: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Colors.lightBlueAccent,
                          ),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(
                              builder: (context) => AuthenticationScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "ورورد به حساب کاربری",
                          style: AppTextStyle.subTitle.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return SizedBox(
                  height: size.height * .3,
                  child: Center(child: Text("در حال بروزرسانی اطلاعات...")),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
