class Item {
  final int productId;
  final int count;
  final int id;

  Item({required this.productId, required this.count, required this.id});

  factory Item.fromJson(Map<String, dynamic> element) {
    return Item(
      productId: element['product_id'],
      count: element['count'],
      id: element['id'],
    );
  }
}
