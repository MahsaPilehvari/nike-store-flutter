import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/repository/order_repository.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/extensions.dart';
import 'package:nike_store/resources/make_farsi_numbers.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/order_history/bloc/order_history_bloc.dart';
import 'package:nike_store/widgets/customized_app_bar.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: BlocProvider(
        create: (context) =>
            OrderHistoryBloc(orderRepository)..add(OrderHistoryInit()),
        child: Scaffold(
          appBar: CustomizedAppBar(
            size: size,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: Icon(CupertinoIcons.chevron_right),
                ),
                Expanded(
                  child: Center(
                    child: Text("سوابق سفارش", style: AppTextStyle.title),
                  ),
                ),
              ],
            ),
          ),
          body: BlocBuilder<OrderHistoryBloc, OrderHistoryState>(
            builder: (context, state) {
              if (state is OrderHistoryLoaded) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: state.orderHistory.length,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(8),
                        margin: EdgeInsets.all(8),
                        height: size.height / 3.2,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.dividerColor,
                              spreadRadius: 2,
                              blurRadius: 3,
                              offset: Offset(0, 3),
                            ),
                          ],
                          border: Border.all(color: AppColors.dividerColor),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "شناسه سفارش",
                                    style: AppTextStyle.subTitle,
                                  ),
                                  Text(
                                    makeNumbersPn(
                                      state.orderHistory[index].id.toString(),
                                    ),

                                    style: AppTextStyle.subTitle,
                                  ),
                                ],
                              ),
                            ),
                            Divider(color: AppColors.dividerColor),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("مبلغ", style: AppTextStyle.subTitle),
                                  Text(
                                    makeNumbersPn(
                                      state
                                          .orderHistory[index]
                                          .payablePrice
                                          .separateWithColon
                                          .toString(),
                                    ).addLable,
                                    style: AppTextStyle.subTitle,
                                  ),
                                ],
                              ),
                            ),
                            Divider(color: AppColors.dividerColor),
                            Expanded(
                              child: ListView.builder(
                                padding: EdgeInsets.all(4),
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    state.orderHistory[index].orderItems.length,
                                itemBuilder: (context, itemIndex) {
                                  final orderItems =
                                      state.orderHistory[index].orderItems;
                                  return Container(
                                    width: size.width / 4,
                                    height: size.width / 4,
                                    margin: EdgeInsets.all(4),

                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        orderItems[itemIndex].image,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              } else if (state is OrderHistoryLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is OrderHistoryError) {
                return Text("data");
              }
              return SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
