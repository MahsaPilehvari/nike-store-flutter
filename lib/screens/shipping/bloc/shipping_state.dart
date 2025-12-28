part of 'shipping_bloc.dart';

sealed class ShippingState extends Equatable {
  const ShippingState();

  @override
  List<Object> get props => [];
}

final class ShippingInitial extends ShippingState {}

final class ShippingLoading extends ShippingState {}

final class ShippingError extends ShippingState {
  final String message;

  const ShippingError({required this.message});
  @override
  List<Object> get props => [message];
}

final class ShippingSuccess extends ShippingState {
  final OrderSubmissionResult result;

  const ShippingSuccess({required this.result});
  @override
  List<Object> get props => [result];
}
