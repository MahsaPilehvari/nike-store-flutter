import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/model/product.dart';
import 'package:nike_store/data/repository/banner_repository.dart';
import 'package:nike_store/data/repository/product_repo.dart';
import 'package:nike_store/gen/assets.gen.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/app_strings.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/home/bloc/home_bloc.dart';
import 'package:nike_store/screens/product_list/product_list_screen.dart';
import 'package:nike_store/widgets/app_error.dart';
import 'package:nike_store/widgets/banner_widget.dart';
import 'package:nike_store/widgets/product_list_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController searchController;

  @override
  void initState() {
    searchController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) {
        final homeBloc = HomeBloc(
          iBannerRepository: bannerRepository,
          iProductRepository: productRepository,
        );
        homeBloc.add(HomeInit());
        return homeBloc;
      },
      child: SafeArea(
        child: Scaffold(
          body: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              if (state is HomeLoaded) {
                return ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    switch (index) {
                      case 0:
                        return Container(
                          height: 60,
                          alignment: Alignment.center,
                          child: Image.asset(
                            Assets.images.nikeLogo.path,
                            height: 30,
                          ),
                        );
                      case 1:
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: SizedBox(
                            height: size.height * .1,
                            width: size.width * .8,
                            child: TextField(
                              controller: searchController,
                              textInputAction: TextInputAction.search,
                              style: AppTextStyle.body,
                              onSubmitted: (value) {
                                _search(context);
                              },
                              decoration: InputDecoration(
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.never,

                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(28),
                                  borderSide: BorderSide(
                                    color: AppColors.dividerColor,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(28),
                                  borderSide: BorderSide(
                                    color: AppColors.primary,
                                  ),
                                ),
                                label: Text("جستجو"),
                                prefixIcon: IconButton(
                                  onPressed: () {
                                    _search(context);
                                  },
                                  icon: Icon(Icons.search),
                                ),
                                isCollapsed: false,
                              ),
                            ),
                          ),
                        );

                      case 2:
                        return state.bannerList.isNotEmpty
                            ? BannerWidget(banner: state.bannerList)
                            : const SizedBox.shrink();
                      case 3:
                        return state.latestProducts.isNotEmpty
                            ? ProductListView(
                                borderRadius: BorderRadius.circular(8),
                                title: AppStrings.latest,
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => ProductListScreen(
                                        sort: ProductSort.latest,
                                      ),
                                    ),
                                  );
                                },
                                productList: state.latestProducts,
                              )
                            : const SizedBox.shrink();
                      case 4:
                        return state.popularProducts.isNotEmpty
                            ? ProductListView(
                                borderRadius: BorderRadius.circular(8),
                                title: AppStrings.popular,
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => ProductListScreen(
                                        sort: ProductSort.popular,
                                      ),
                                    ),
                                  );
                                },
                                productList: state.popularProducts,
                              )
                            : const SizedBox.shrink();
                      default:
                        return Container();
                    }
                  },
                );
              } else if (state is HomeLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is HomeError) {
                return AppError(
                  error: state.message,
                  onPressed: () {
                    BlocProvider.of<HomeBloc>(context).add(HomeRefresh());
                  },
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }

  void _search(BuildContext context) async {
    if (searchController.text.isEmpty) return;

    FocusScope.of(context).unfocus();

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) =>
            ProductListScreen.search(searchTerm: searchController.text),
      ),
    );

    searchController.clear();
  }
}
