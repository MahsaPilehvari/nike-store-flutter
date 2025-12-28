part of 'order_history_bloc.dart';

sealed class OrderHistoryState extends Equatable {
  const OrderHistoryState();

  @override
  List<Object> get props => [];
}

final class OrderHistoryLoading extends OrderHistoryState {}

final class OrderHistoryLoaded extends OrderHistoryState {
  final List<OrderHistory> orderHistory;

  const OrderHistoryLoaded({required this.orderHistory});
  @override
  List<Object> get props => [orderHistory];
}

final class OrderHistoryError extends OrderHistoryState {
  final String message;

  const OrderHistoryError({required this.message});

  @override
  List<Object> get props => [message];
}
