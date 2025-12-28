import 'package:nike_store/data/config/remote_config.dart';
import 'package:nike_store/data/data_src/order_data_src.dart';
import 'package:nike_store/data/model/order_checkout.dart';
import 'package:nike_store/data/model/order_history.dart';
import 'package:nike_store/data/model/order_submission.dart';

abstract class IOrderRepository {
  Future<OrderSubmissionResult> submitOrder(OrderSubmissionParams params);
  Future<OrderCheckout> checkOrder(int orderId);
  Future<List<OrderHistory>> getOrderList();
}

class OrderRepository implements IOrderRepository {
  final IOrderDataSrc _iOrderDataSrc;

  OrderRepository(this._iOrderDataSrc);

  @override
  Future<OrderSubmissionResult> submitOrder(OrderSubmissionParams params) =>
      _iOrderDataSrc.submitOrder(params);

  @override
  Future<OrderCheckout> checkOrder(int orderId) =>
      _iOrderDataSrc.checkOrder(orderId);

  @override
  Future<List<OrderHistory>> getOrderList() => _iOrderDataSrc.getOrderHistory();
}

final OrderRepository orderRepository = OrderRepository(
  OrderRemoteDataSrc(DioManager.dio),
);
