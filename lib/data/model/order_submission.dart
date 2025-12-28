class OrderSubmissionResult {
  final int orderId;
  final String bankGatewayUrl;

  const OrderSubmissionResult({
    required this.orderId,
    required this.bankGatewayUrl,
  });

  factory OrderSubmissionResult.fromJson(Map<String, dynamic> element) {
    return OrderSubmissionResult(
      orderId: element["order_id"],
      bankGatewayUrl: element['bank_gateway_url'],
    );
  }
}

class OrderSubmissionParams {
  final String firstName;
  final String lastName;
  final String address;
  final String mobile;
  final String postalCode;
  final PaymentMethod paymentMethod;

  OrderSubmissionParams({
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.mobile,
    required this.postalCode,
    required this.paymentMethod,
  });
}

enum PaymentMethod { online, cashOnDelivery }
