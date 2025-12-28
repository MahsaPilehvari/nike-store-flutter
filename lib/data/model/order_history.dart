import 'package:nike_store/data/model/product.dart';

class OrderHistory {
  final int id;
  final int payablePrice;
  final String date;
  final String address;
  final List<Product> orderItems;

  OrderHistory({
    required this.id,
    required this.payablePrice,
    required this.date,
    required this.address,
    required this.orderItems,
  });

  factory OrderHistory.fromJson(Map<String, dynamic> element) {
    return OrderHistory(
      id: element['id'],
      payablePrice: element['payable'],
      date: element['date'],
      address: element['address'],
      orderItems: [
        Product(
          id: 525,
          title: "کتانی نایک ریزا",
          price: 1003685,
          previousPrice: 1003000,
          discount: 1,
          image: "https://s3.7learn.com/7learn_8VJdLr73/shoes1-pexzckm8.webp",
        ),
        Product(
          id: 509,
          title: "نایک اوریجین",
          price: 1039353,
          previousPrice: 1039325,
          discount: 19,
          image: "https://s3.7learn.com/7learn_PxPdLQx8/shoes2-gucyt40k.webp",
        ),
        Product(
          id: 494,
          title: "نایک رنر ۴۰",
          price: 1104700,
          previousPrice: 1104681,
          discount: 19,
          image: "https://s3.7learn.com/7learn_8Al0YGAz/shoes4-swfa9g0z.webp",
        ),
        Product(
          id: 551,
          title: "کتانی نایک پالس",
          price: 1192742,
          previousPrice: 1192728,
          discount: 14,
          image: "https://s3.7learn.com/7learn_PxPdLQx8/shoes2-gucyt40k.webp",
        ),
        Product(
          id: 486,
          title: "نایک سوپر ری‌اکت",
          price: 1198861,
          previousPrice: 1198847,
          discount: 14,
          image: "https://s3.7learn.com/7learn_8VJdLr73/shoes1-pexzckm8.webp",
        ),
        Product(
          id: 517,
          title: "نایک پریسیژن",
          price: 1104700,
          previousPrice: 1104681,
          discount: 19,
          image: "https://s3.7learn.com/7learn_PxPdLQx8/shoes2-gucyt40k.webp",
        ),
        Product(
          id: 488,
          title: "کتانی نایک اپیک",
          price: 1192742,
          previousPrice: 1192728,
          discount: 14,
          image: "https://s3.7learn.com/7learn_8Al0YGAz/shoes4-swfa9g0z.webp",
        ),
        Product(
          id: 503,
          title: "نایک سوپر ری‌اکت",
          price: 1198861,
          previousPrice: 1198847,
          discount: 14,
          image: "https://s3.7learn.com/7learn_PxPdLQx8/shoes2-gucyt40k.webp",
        ),
      ],
    );
  }
}
