import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/repository/order_repository.dart';
import 'package:nike_store/resources/extensions.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/receipt/bloc/payment_receipt_bloc.dart';
import 'package:nike_store/widgets/app_error.dart';
import 'package:nike_store/widgets/customized_app_bar.dart';

class PaymentReceiptScreen extends StatelessWidget {
  final int orderId;
  const PaymentReceiptScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: BlocProvider(
        create: (context) =>
            PaymentReceiptBloc(orderRepository)
              ..add(PaymentReceiptInit(orderId: orderId)),
        child: Scaffold(
          appBar: CustomizedAppBar(
            size: size,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(CupertinoIcons.arrow_right, size: 22),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                Text("رسید پرداخت", style: AppTextStyle.title),
              ],
            ),
          ),
          body: BlocBuilder<PaymentReceiptBloc, PaymentReceiptState>(
            builder: (context, state) {
              if (state is PaymentReceiptLoaded) {
                return Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color.fromARGB(255, 223, 213, 213),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Text(
                            state.result.purchaseSuccess
                                ? "پرداخت با موفقیت انجام شد"
                                : "پرداخت در محل",
                            style: AppTextStyle.title.copyWith(
                              color: Colors.blueAccent,
                            ),
                          ),
                          SizedBox(height: 32),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "وضعیت سفارش",
                                style: AppTextStyle.caption.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                state.result.paymentStatus,
                                style: AppTextStyle.subTitle,
                              ),
                            ],
                          ),
                          Divider(thickness: 1, height: 32),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "مبلغ",
                                style: AppTextStyle.caption.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                makeNumbersPn(
                                  state.result.payablePrice.separateWithColon
                                      .toString(),
                                ).addLable,
                                style: AppTextStyle.subTitle,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          Colors.lightBlueAccent,
                        ),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      onPressed: () {
                        Navigator.popUntil(context, (route) => route.isFirst);
                      },
                      child: Text(
                        "بازگشت به صفحه اصلی",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                );
              } else if (state is PaymentReceiptLoading &&
                  state is PaymentReceiptInitial) {
                return Center(child: CircularProgressIndicator());
              } else if (state is PaymentReceiptError) {
                return AppError(error: state.message, onPressed: () {});
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}
