class OrderCheckout {
  final bool purchaseSuccess;
  final int payablePrice;
  final String paymentStatus;

  OrderCheckout({
    required this.purchaseSuccess,
    required this.payablePrice,
    required this.paymentStatus,
  });

  factory OrderCheckout.fromJson(Map<String, dynamic> element) {
    return OrderCheckout(
      purchaseSuccess: element["purchase_success"],
      payablePrice: element["payable_price"],
      paymentStatus: element["payment_status"],
    );
  }
}
