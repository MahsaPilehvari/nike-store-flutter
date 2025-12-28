import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nike_store/data/model/order_history.dart';
import 'package:nike_store/data/repository/order_repository.dart';
import 'package:nike_store/utilities/error_handler.dart';

part 'order_history_event.dart';
part 'order_history_state.dart';

class OrderHistoryBloc extends Bloc<OrderHistoryEvent, OrderHistoryState> {
  final OrderRepository _iorderRepository;
  OrderHistoryBloc(this._iorderRepository) : super(OrderHistoryLoading()) {
    on<OrderHistoryEvent>((event, emit) async {
      if (event is OrderHistoryInit) {
        try {
          emit(OrderHistoryLoading());
          final orderHistory = await _iorderRepository.getOrderList();
          emit(OrderHistoryLoaded(orderHistory: orderHistory));
        } catch (e) {
          String errorMessage = ErrorHandler.extractMessage(e);
          emit(OrderHistoryError(message: errorMessage));
        }
      }
    });
  }
}
