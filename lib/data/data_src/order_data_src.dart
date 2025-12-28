import 'package:dio/dio.dart';
import 'package:nike_store/data/endpoints.dart';
import 'package:nike_store/data/model/order_checkout.dart';
import 'package:nike_store/data/model/order_history.dart';
import 'package:nike_store/data/model/order_submission.dart';
import 'package:nike_store/utilities/http_response_validator.dart';

abstract class IOrderDataSrc {
  Future<OrderSubmissionResult> submitOrder(OrderSubmissionParams params);
  Future<OrderCheckout> checkOrder(int orderId);
  Future<List<OrderHistory>> getOrderHistory();
}

class OrderRemoteDataSrc implements IOrderDataSrc {
  final Dio httpClient;
  OrderRemoteDataSrc(this.httpClient);

  @override
  Future<OrderSubmissionResult> submitOrder(
    OrderSubmissionParams params,
  ) async {
    final response = await httpClient.post(
      EndPoints.orderSubmissionUrl,
      data: {
        "first_name": params.firstName,
        "last_name": params.lastName,
        "postal_code": params.postalCode,
        "mobile": params.mobile,
        "address": params.address,
        "payment_method": params.paymentMethod == PaymentMethod.online
            ? "online"
            : "cash_on_delivery",
      },
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    return OrderSubmissionResult.fromJson(response.data);
  }

  @override
  Future<OrderCheckout> checkOrder(int orderId) async {
    final response = await httpClient.get(
      EndPoints.checkoutOrderUrl + orderId.toString(),
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    return OrderCheckout.fromJson(response.data);
  }

  @override
  Future<List<OrderHistory>> getOrderHistory() async {
    List<OrderHistory> orderList = [];
    final response = await httpClient.get(EndPoints.orderHistoryUrl);
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    for (var element in response.data) {
      orderList.add(OrderHistory.fromJson(element));
    }

    return orderList;
  }
}
