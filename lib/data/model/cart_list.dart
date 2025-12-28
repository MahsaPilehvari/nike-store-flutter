class CartList {
  final List<CartItems> cartItems;
  int payablePrice;
  int totalPrice;
  int shippingCost;

  CartList({
    required this.cartItems,
    required this.payablePrice,
    required this.totalPrice,
    required this.shippingCost,
  });

  factory CartList.fromJson(Map<String, dynamic> element) {
    return CartList(
      cartItems:
          (element['cart_items'] as List<dynamic>?)
              ?.map((e) => CartItems.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      payablePrice: element["payable_price"],
      totalPrice: element['total_price'],
      shippingCost: element['shipping_cost'],
    );
  }
}

class CartItems {
  final int cartItemId;
  int count;
  final ProductCart product;
  bool deleteButtonLoading;
  bool changeCountButtonLoading;

  CartItems({
    required this.cartItemId,
    required this.count,
    required this.product,
    this.deleteButtonLoading = false,
    this.changeCountButtonLoading = false,
  });

  factory CartItems.fromJson(Map<String, dynamic> element) {
    return CartItems(
      cartItemId: element['cart_item_id'] ?? 0,
      count: element['count'] ?? 0,
      product: ProductCart.fromJson(element['product']),
    );
  }
}

class ProductCart {
  final int id;
  final int price;
  final int finalPrice;
  final int status;
  final int categoryId;
  final int views;
  final String image;
  final String title;

  ProductCart({
    required this.id,
    required this.price,
    required this.finalPrice,
    required this.status,
    required this.categoryId,
    required this.views,
    required this.image,
    required this.title,
  });

  factory ProductCart.fromJson(Map<String, dynamic> element) {
    return ProductCart(
      id: element["id"] ?? 0,
      price: element["price"] ?? 0,
      finalPrice: (element["price"] - element["discount"]) ?? 0,
      status: element["status"],
      categoryId: element["category_id"] ?? 0,
      views: element["views"] ?? 0,
      image: element["image"] ?? '',
      title: element["title"] ?? '',
    );
  }
}
