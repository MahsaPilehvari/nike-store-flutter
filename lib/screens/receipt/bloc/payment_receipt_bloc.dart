import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nike_store/data/model/order_checkout.dart';
import 'package:nike_store/data/repository/order_repository.dart';
import 'package:nike_store/utilities/error_handler.dart';

part 'payment_receipt_event.dart';
part 'payment_receipt_state.dart';

class PaymentReceiptBloc
    extends Bloc<PaymentReceiptEvent, PaymentReceiptState> {
  final IOrderRepository _iOrderRepository;
  PaymentReceiptBloc(this._iOrderRepository) : super(PaymentReceiptInitial()) {
    on<PaymentReceiptEvent>((event, emit) async {
      if (event is PaymentReceiptInit) {
        emit(PaymentReceiptLoading());
        try {
          final result = await _iOrderRepository.checkOrder(event.orderId);
          emit(PaymentReceiptLoaded(result: result));
        } catch (e) {
          String errorMessage = ErrorHandler.extractMessage(e);
          emit(PaymentReceiptError(message: errorMessage));
        }
      }
    });
  }
}
