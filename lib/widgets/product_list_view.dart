import 'package:flutter/material.dart';
import 'package:nike_store/data/model/product.dart';
import 'package:nike_store/resources/app_strings.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/widgets/product_item.dart';

class ProductListView extends StatelessWidget {
  final String title;
  final BorderRadius borderRadius;
  final Function() onPressed;
  final List<Product> productList;
  const ProductListView({
    super.key,
    required this.title,
    required this.onPressed,
    required this.productList,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: AppTextStyle.title.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              TextButton(
                onPressed: onPressed,
                child: Text(
                  AppStrings.seeAll,
                  style: AppTextStyle.title.copyWith(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: size.height * .27,
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 8),
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: productList.length,
            itemBuilder: (context, index) {
              return ProductItem(
                size: size,
                product: productList[index],
                borderRadius: borderRadius,
              );
            },
          ),
        ),
      ],
    );
  }
}
