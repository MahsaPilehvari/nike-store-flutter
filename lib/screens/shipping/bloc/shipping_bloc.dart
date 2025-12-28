import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nike_store/data/model/order_submission.dart';
import 'package:nike_store/data/repository/order_repository.dart';
import 'package:nike_store/utilities/error_handler.dart';

part 'shipping_event.dart';
part 'shipping_state.dart';

class ShippingBloc extends Bloc<ShippingEvent, ShippingState> {
  final IOrderRepository iOrderRepository;
  ShippingBloc(this.iOrderRepository) : super(ShippingInitial()) {
    on<ShippingEvent>((event, emit) async {
      if (event is PaymentEvent) {
        emit(ShippingLoading());
        try {
          final result = await iOrderRepository.submitOrder(event.params);
          emit(ShippingSuccess(result: result));
        } catch (e) {
          String errorMessage = ErrorHandler.extractMessage(e);
          emit(ShippingError(message: errorMessage));
        }
      }
    });
  }
}
