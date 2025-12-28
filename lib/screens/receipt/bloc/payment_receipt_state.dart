part of 'payment_receipt_bloc.dart';

sealed class PaymentReceiptState extends Equatable {
  const PaymentReceiptState();

  @override
  List<Object> get props => [];
}

final class PaymentReceiptInitial extends PaymentReceiptState {}

final class PaymentReceiptLoading extends PaymentReceiptState {}

final class PaymentReceiptError extends PaymentReceiptState {
  final String message;

  const PaymentReceiptError({required this.message});
  @override
  List<Object> get props => [message];
}

final class PaymentReceiptLoaded extends PaymentReceiptState {
  final OrderCheckout result;

  const PaymentReceiptLoaded({required this.result});
  @override
  List<Object> get props => [result];
}
