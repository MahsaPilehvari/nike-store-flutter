part of 'shipping_bloc.dart';

sealed class ShippingEvent extends Equatable {
  const ShippingEvent();

  @override
  List<Object> get props => [];
}

class PaymentEvent extends ShippingEvent {
  final OrderSubmissionParams params;

  const PaymentEvent({required this.params});
}
