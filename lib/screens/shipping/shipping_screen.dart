import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/model/order_submission.dart';
import 'package:nike_store/data/repository/order_repository.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/payment_webview.dart';
import 'package:nike_store/screens/receipt/payment_receipt_screen.dart';
import 'package:nike_store/screens/shipping/bloc/shipping_bloc.dart';
import 'package:nike_store/widgets/app_error.dart';
import 'package:nike_store/widgets/app_text_field.dart';
import 'package:nike_store/widgets/cart_price_info.dart';
import 'package:nike_store/widgets/customized_app_bar.dart';

class ShippingScreen extends StatefulWidget {
  final int payablePrice;
  final int totalPrice;
  final int shippingCost;
  const ShippingScreen({
    super.key,
    required this.payablePrice,
    required this.totalPrice,
    required this.shippingCost,
  });

  @override
  State<ShippingScreen> createState() => _ShippingScreenState();
}

class _ShippingScreenState extends State<ShippingScreen> {
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController postalCodeController;
  late TextEditingController phoneNumberController;
  late TextEditingController addressController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    postalCodeController = TextEditingController();
    phoneNumberController = TextEditingController();
    addressController = TextEditingController();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    postalCodeController.dispose();
    phoneNumberController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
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
              Text(
                "انتخاب تحویل گیرنده و شیوه پرداخت",
                style: AppTextStyle.title,
              ),
            ],
          ),
        ),
        body: BlocProvider(
          create: (context) => ShippingBloc(orderRepository),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8.0, 16, 8, 20),
              child: Form(
                key: _formKey,
                child: Center(
                  child: BlocConsumer<ShippingBloc, ShippingState>(
                    listener: (BuildContext context, ShippingState state) {
                      if (state is ShippingSuccess) {
                        if (state.result.bankGatewayUrl.isNotEmpty) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: ((context) => PaymentWebViewScreen(
                                orderId: state.result.orderId,
                                bankGatewayUrl: state.result.bankGatewayUrl,
                              )),
                            ),
                          );
                        } else {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => PaymentReceiptScreen(
                                orderId: state.result.orderId,
                              ),
                            ),
                          );
                        }
                      }
                    },
                    builder: (context, state) {
                      if (state is ShippingInitial) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppTextField(
                              width: size.width,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'لطفا نام خود را وارد کنید';
                                }
                                return null;
                              },
                              height: size.height / 12,
                              style: AppTextStyle.body.copyWith(fontSize: 16),
                              label: "نام ",
                              controller: firstNameController,
                              keyboardType: TextInputType.text,
                            ),
                            AppTextField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'لطفا  نام خانوادگی خود را وارد کنید';
                                }
                                return null;
                              },
                              width: size.width,
                              height: size.height / 12,
                              style: AppTextStyle.body.copyWith(fontSize: 16),
                              label: "نام خانوادگی",
                              controller: lastNameController,
                              keyboardType: TextInputType.text,
                            ),
                            AppTextField(
                              width: size.width,
                              height: size.height / 12,
                              validator: (value) {
                                if (value!.length < 10) {
                                  return 'لطفا کد پستی 10 رقمی را وارد کنید';
                                }
                                return null;
                              },
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                              ),
                              label: "کدپستی",
                              controller: postalCodeController,
                              keyboardType: TextInputType.text,
                            ),
                            AppTextField(
                              width: size.width,
                              height: size.height / 12,
                              style: AppTextStyle.body.copyWith(fontSize: 16),
                              label: "شماره موبایل",
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'شماره موبایل الزامی است';
                                } else if (value.length != 11) {
                                  return 'شماره موبایل باید 11 رقم باشد';
                                } else if (!value.startsWith('09')) {
                                  return 'شماره باید با 09 شروع شود';
                                }
                                return null;
                              },

                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(11),
                              ],
                              controller: phoneNumberController,
                              keyboardType: TextInputType.text,
                            ),
                            AppTextField(
                              width: size.width,
                              height: size.height / 12,
                              style: AppTextStyle.body.copyWith(fontSize: 16),
                              label: "آدرس تحویل گیرنده",
                              validator: (value) {
                                if (value!.length < 20) {
                                  return 'آدرس ثبت شده باید حداقل 20 کاراکتر باشد';
                                }
                                return null;
                              },
                              controller: addressController,
                              keyboardType: TextInputType.text,
                            ),
                            CartPriceInfo(
                              payablePrice: widget.payablePrice,
                              totalPrice: widget.totalPrice,
                              shippingCost: widget.shippingCost,
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                OutlinedButton(
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      final params = OrderSubmissionParams(
                                        firstName: firstNameController.text,
                                        lastName: lastNameController.text,
                                        address: addressController.text,
                                        mobile: phoneNumberController.text,
                                        postalCode: postalCodeController.text,
                                        paymentMethod:
                                            PaymentMethod.cashOnDelivery,
                                      );
                                      context.read<ShippingBloc>().add(
                                        PaymentEvent(params: params),
                                      );
                                    }
                                  },
                                  child: state is ShippingLoading
                                      ? CupertinoActivityIndicator()
                                      : Text(
                                          "پرداخت در محل",
                                          style: AppTextStyle.subTitle,
                                        ),
                                ),
                                SizedBox(width: 10),
                                ElevatedButton(
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                      Colors.lightBlueAccent,
                                    ),
                                    shape: WidgetStatePropertyAll(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                    ),
                                  ),
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      final params = OrderSubmissionParams(
                                        firstName: firstNameController.text,
                                        lastName: lastNameController.text,
                                        address: addressController.text,
                                        mobile: phoneNumberController.text,
                                        postalCode: postalCodeController.text,
                                        paymentMethod: PaymentMethod.online,
                                      );
                                      context.read<ShippingBloc>().add(
                                        PaymentEvent(params: params),
                                      );
                                    }
                                  },

                                  child: state is ShippingLoading
                                      ? CupertinoActivityIndicator()
                                      : Text(
                                          "پرداخت اینترنتی",
                                          style: AppTextStyle.subTitle,
                                        ),
                                ),
                              ],
                            ),
                          ],
                        );
                      } else if (state is ShippingError) {
                        return AppError(
                          error: state.message,
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
