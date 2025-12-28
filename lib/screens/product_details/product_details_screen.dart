import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/favotite_manager.dart';
import 'package:nike_store/data/model/product.dart';
import 'package:nike_store/data/repository/comments_repository.dart';
import 'package:nike_store/resources/app_strings.dart';
import 'package:nike_store/resources/extensions.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/add_comment/add_comment_screen.dart';
import 'package:nike_store/screens/product_details/comments/bloc/comment_bloc.dart';
import 'package:nike_store/screens/product_details/comments/comment_list.dart';
import 'package:nike_store/screens/shopping_cart/bloc/shopping_cart_bloc.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final GlobalKey<ScaffoldMessengerState> _scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) =>
          CommentBloc(commentsRepository, widget.product.id)
            ..add(LoadCommentList()),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: ScaffoldMessenger(
            key: _scaffoldKey,
            child: Scaffold(
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButton:
                  BlocConsumer<ShoppingCartBloc, ShoppingCartState>(
                    listener: (context, state) {
                      if (state is ItemAddedState) {
                        _scaffoldKey.currentState?.showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.greenAccent,
                            content: Text('با موفقیت به سبد افزوده شد'),
                          ),
                        );
                        context.read<ShoppingCartBloc>().add(CartInitEvent());
                      } else if (state is CartErrorState) {
                        _scaffoldKey.currentState?.showSnackBar(
                          SnackBar(
                            backgroundColor: const Color.fromARGB(
                              255,
                              248,
                              6,
                              6,
                            ),
                            content: Text(state.message),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return SizedBox(
                        width: size.width * .8,
                        height: size.height * .07,
                        child: FloatingActionButton.extended(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(60),
                          ),
                          backgroundColor: const Color.fromARGB(
                            255,
                            36,
                            34,
                            34,
                          ),
                          onPressed: () {
                            context.read<ShoppingCartBloc>().add(
                              AddToCArtEvent(productId: widget.product.id),
                            );
                          },
                          label: state is CartLoadingState
                              ? CupertinoActivityIndicator(color: Colors.white)
                              : Text(
                                  AppStrings.addToCart,
                                  style: AppTextStyle.title.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),
              body: CustomScrollView(
                physics: BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    expandedHeight: size.width * .6,
                    flexibleSpace: CachedNetworkImage(
                      imageUrl: widget.product.image,
                      fit: BoxFit.cover,
                    ),
                    foregroundColor: AppColors.primaryText,
                    actions: [
                      IconButton(
                        onPressed: () {
                          if (!favoriteManager.isFavorite(widget.product)) {
                            favoriteManager.addFavorite(widget.product);
                          } else {
                            favoriteManager.deleteFovorite(widget.product);
                          }
                          setState(() {});
                        },
                        icon: Icon(
                          favoriteManager.isFavorite(widget.product)
                              ? CupertinoIcons.heart_fill
                              : CupertinoIcons.heart,
                        ),
                      ),
                    ],
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                widget.product.title,
                                style: AppTextStyle.title,
                              ),
                              Column(
                                children: [
                                  Text(
                                    makeNumbersPn(
                                      widget.product.price.separateWithColon
                                          .toString(),
                                    ).addLable,
                                    style: AppTextStyle.caption.copyWith(
                                      color: AppColors.primaryText,
                                    ),
                                  ),
                                  Text(
                                    makeNumbersPn(
                                      widget
                                          .product
                                          .previousPrice
                                          .separateWithColon
                                          .toString(),
                                    ).addLable,
                                    style: AppTextStyle.caption.copyWith(
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Text(
                            'این کتونی شدیدا برای دویدن و راه رفتن مناسب هست و تقریبا. هیچ فشار مخربی رو نمیذارد به پا و زانوان شما انتقال داده شود',
                            style: AppTextStyle.body,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.comments,
                                style: AppTextStyle.subTitle.copyWith(
                                  color: Colors.grey,
                                ),
                              ),
                              Builder(
                                builder: (innerContext) {
                                  return TextButton(
                                    onPressed: () {
                                      final commentBloc = innerContext
                                          .read<CommentBloc>();
                                      showModalBottomSheet(
                                        useRootNavigator: true,
                                        isScrollControlled: true,
                                        context: context,
                                        builder: (context) {
                                          return BlocProvider.value(
                                            value: commentBloc,
                                            child: AddCommentScreen(
                                              productId: widget.product.id,
                                              scaffoldMessenger:
                                                  _scaffoldKey.currentState,
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Text(
                                      AppStrings.recordComments,
                                      style: AppTextStyle.subTitle.copyWith(
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  CommentList(productId: widget.product.id),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
