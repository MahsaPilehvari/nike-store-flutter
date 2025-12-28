import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/model/product.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/data/repository/cart_repository.dart';
import 'package:nike_store/data/repository/product_repo.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/product_list/bloc/product_list_bloc.dart';
import 'package:nike_store/screens/shopping_cart/shopping_cart_screen.dart';
import 'package:nike_store/widgets/cart_badge.dart';
import 'package:nike_store/widgets/customized_app_bar.dart';
import 'package:nike_store/widgets/product_item.dart';

class ProductListScreen extends StatefulWidget {
  final int sort;
  final String searchTerm;

  const ProductListScreen({
    super.key,
    required this.sort,
    this.searchTerm = "",
  });

  const ProductListScreen.search({
    super.key,
    this.sort = ProductSort.latest,
    required this.searchTerm,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

enum ViewType { grid, list }

class _ProductListScreenState extends State<ProductListScreen> {
  ViewType selectedViewType = ViewType.grid;

  void _handleCartItemsCount() {
    if (AuthRepository.authValueNotifier.value != null) {
      cartRepository.countcartItems();
    } else {
      CartRepository.cartItemsValueNotifier.value = 0;
    }
  }

  @override
  void initState() {
    AuthRepository.authValueNotifier.addListener((_handleCartItemsCount));

    super.initState();
  }

  @override
  void dispose() {
    AuthRepository.authValueNotifier.removeListener(_handleCartItemsCount);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomizedAppBar(
          size: size,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(CupertinoIcons.arrow_right, size: 22),
                  ),
                  Text(
                    widget.searchTerm.isEmpty
                        ? 'کفش های ورزشی'
                        : 'نتایج جستجو برای : ${widget.searchTerm}',
                    style: AppTextStyle.title,
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ShoppingCartScreen(),
                    ),
                  );
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(CupertinoIcons.cart),
                    Positioned(
                      right: -5,
                      top: -5,
                      child: ValueListenableBuilder<int>(
                        valueListenable: CartRepository.cartItemsValueNotifier,
                        builder: (context, value, child) {
                          return CartBadge(value: value);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: BlocProvider(
          create: (context) {
            final bloc = ProductListBloc(productRepository);
            bloc.add(
              ProductListInit(sort: widget.sort, searchTerm: widget.searchTerm),
            );
            return bloc;
          },
          child: BlocBuilder<ProductListBloc, ProductListState>(
            builder: (context, state) {
              if (state is ProductListLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is ProductListLoaded) {
                return Column(
                  children: [
                    if (widget.searchTerm.isEmpty)
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey,
                              blurRadius: 4,
                              offset: Offset(0, 3),
                            ),
                          ],
                          color: Colors.white,
                        ),
                        height: size.height * 0.08,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  final contextBloc = context;
                                  showModalBottomSheet(
                                    context: contextBloc,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(32),
                                      ),
                                    ),
                                    builder: (contextModal) {
                                      return SizedBox(
                                        height: size.height * 0.3,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 24,
                                          ),
                                          child: Column(
                                            children: [
                                              Text(
                                                " مرتب سازی بر اساس ",
                                                style: AppTextStyle.title,
                                              ),
                                              Expanded(
                                                child: ListView.builder(
                                                  itemCount:
                                                      state.sortNames.length,
                                                  itemBuilder: (context, index) {
                                                    final selectedSortIndex =
                                                        state.sort;
                                                    return InkWell(
                                                      onTap: () {
                                                        BlocProvider.of<
                                                              ProductListBloc
                                                            >(contextBloc)
                                                            .add(
                                                              ProductListInit(
                                                                sort: index,
                                                                searchTerm: widget
                                                                    .searchTerm,
                                                              ),
                                                            );
                                                        Navigator.pop(context);
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.fromLTRB(
                                                              16,
                                                              8.0,
                                                              16,
                                                              8,
                                                            ),
                                                        child: SizedBox(
                                                          height: 32,
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                state
                                                                    .sortNames[index],
                                                              ),
                                                              SizedBox(
                                                                width: 8,
                                                              ),
                                                              if (selectedSortIndex ==
                                                                  index)
                                                                Icon(
                                                                  CupertinoIcons
                                                                      .check_mark_circled_solid,

                                                                  color: AppColors
                                                                      .primary,
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Row(
                                  children: [
                                    Icon(CupertinoIcons.sort_down),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "مرتب سازی",
                                          style: AppTextStyle.subTitle,
                                        ),
                                        Text(
                                          ProductSort.sortNames[state.sort],
                                          style: AppTextStyle.caption.copyWith(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 1,
                                color: AppColors.dividerColor,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (selectedViewType == ViewType.grid) {
                                        selectedViewType = ViewType.list;
                                      } else {
                                        selectedViewType = ViewType.grid;
                                      }
                                    });
                                  },
                                  icon: Icon(CupertinoIcons.square_grid_2x2),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    state.productList.isNotEmpty
                        ? Expanded(
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    childAspectRatio: .65,
                                    crossAxisSpacing: 2,
                                    crossAxisCount:
                                        selectedViewType == ViewType.grid
                                        ? 2
                                        : 1,
                                    mainAxisSpacing: 8,
                                  ),
                              itemCount: state.productList.length,
                              itemBuilder: (context, index) {
                                final product = state.productList[index];
                                return ProductItem(
                                  size: size,
                                  product: product,
                                  borderRadius: BorderRadius.zero,
                                );
                              },
                            ),
                          )
                        : Expanded(
                            child: Center(
                              child: Text(
                                "محصولی یافت نشد",
                                style: AppTextStyle.title,
                              ),
                            ),
                          ),
                  ],
                );
              } else if (state is ProductListError) {
                return Center(
                  child: Text(
                    'سرور پاسخگو نیست!   ',
                    style: AppTextStyle.title,
                  ),
                );
              }
              return SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
