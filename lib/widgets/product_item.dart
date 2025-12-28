import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nike_store/data/favotite_manager.dart';
import 'package:nike_store/data/model/product.dart';
import 'package:nike_store/resources/extensions.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/product_details/product_details_screen.dart';

class ProductItem extends StatefulWidget {
  final Size size;
  final Product product;
  final BorderRadius borderRadius;

  const ProductItem({
    super.key,
    required this.size,
    required this.product,
    required this.borderRadius,
  });

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ProductDetailsScreen(product: widget.product),
        ),
      ),
      child: Container(
        width: widget.size.width / 3,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 245, 245, 245),
          borderRadius: widget.borderRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  SizedBox.expand(
                    child: ClipRRect(
                      borderRadius: widget.borderRadius,
                      child: CachedNetworkImage(
                        imageUrl: widget.product.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 8,
                    child: InkWell(
                      onTap: () {
                        if (!favoriteManager.isFavorite(widget.product)) {
                          favoriteManager.addFavorite(widget.product);
                        } else {
                          favoriteManager.deleteFovorite(widget.product);
                        }
                        setState(() {});
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color.fromARGB(255, 254, 249, 249),
                        ),
                        child: Icon(
                          favoriteManager.isFavorite(widget.product)
                              ? CupertinoIcons.heart_fill
                              : CupertinoIcons.heart,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(right: 4.0, bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.title,
                    style: AppTextStyle.title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),

                  SizedBox(height: 16),
                  Text(
                    makeNumbersPn(
                      widget.product.price.separateWithColon.toString(),
                    ).addLable,
                    style: AppTextStyle.subTitle,
                  ),
                  Text(
                    makeNumbersPn(
                      widget.product.previousPrice.separateWithColon.toString(),
                    ).addLable,
                    style: AppTextStyle.subTitle.copyWith(
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
