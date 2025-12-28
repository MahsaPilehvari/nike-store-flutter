import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nike_store/data/favotite_manager.dart';
import 'package:nike_store/resources/extensions.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/product_details/product_details_screen.dart';
import 'package:nike_store/widgets/customized_app_bar.dart';

class FavoritesListScreen extends StatelessWidget {
  const FavoritesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: CustomizedAppBar(
          size: size,
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(CupertinoIcons.chevron_right),
              ),
              Expanded(
                child: Center(
                  child: Text("لیست علاقه مندی ها", style: AppTextStyle.title),
                ),
              ),
            ],
          ),
        ),
        body: ValueListenableBuilder(
          valueListenable: favoriteManager.favoriteListenable,
          builder: (context, box, child) {
            final products = box.values.toList();
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductDetailsScreen(product: products[index]),
                        ),
                      );
                    },
                    onLongPress: () {
                      favoriteManager.deleteFovorite(products[index]);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 10.0,
                        left: 10,
                        right: 10,
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: size.width / 3,
                            height: size.width / 3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.network(
                                products[index].image,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    products[index].title,
                                    style: AppTextStyle.title,
                                  ),
                                  SizedBox(height: 30),
                                  Text(
                                    makeNumbersPn(
                                      products[index]
                                          .previousPrice
                                          .separateWithColon
                                          .toString(),
                                    ).addLable,
                                    style: AppTextStyle.subTitle.copyWith(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    makeNumbersPn(
                                      products[index].price.separateWithColon
                                          .toString(),
                                    ).addLable,
                                    style: AppTextStyle.subTitle,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
