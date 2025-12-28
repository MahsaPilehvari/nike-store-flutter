import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/product_details/comments/bloc/comment_bloc.dart';
import 'package:nike_store/widgets/app_text_field.dart';

class AddCommentScreen extends StatelessWidget {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  final int productId;
  final ScaffoldMessengerState? scaffoldMessenger;
  AddCommentScreen({
    super.key,
    required this.productId,
    this.scaffoldMessenger,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom,
          ),
          child: BlocConsumer<CommentBloc, CommentState>(
            listener: (context, state) {
              if (state is CommentAdded) {
                scaffoldMessenger?.showSnackBar(
                  SnackBar(
                    content: Text(
                      "نظر شما با موفقیت ثبت و در انتظار تایید است.",
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
                Navigator.of(context, rootNavigator: true).pop();
              } else if (state is CommentError) {
                scaffoldMessenger?.showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    duration: Duration(seconds: 2),
                  ),
                );
                Navigator.of(context, rootNavigator: true).pop();
              }
            },
            builder: (context, state) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("ثبت نظر", style: AppTextStyle.subTitle),
                  SizedBox(height: 8),
                  AppTextField(
                    label: "عنوان",
                    width: size.width,
                    height: size.height * 0.09,
                    controller: _titleController,
                    keyboardType: TextInputType.text,
                    style: AppTextStyle.body,
                  ),
                  AppTextField(
                    label: "نظر خود را بنویسید",
                    width: size.width,
                    height: size.height * 0.09,
                    controller: _commentController,
                    keyboardType: TextInputType.text,
                    style: AppTextStyle.body,
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      context.read<CommentBloc>().add(
                        AddComment(
                          title: _titleController.text,
                          content: _commentController.text,
                        ),
                      );
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        AppColors.primary,
                      ),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    child: state is CommentLoading
                        ? CupertinoActivityIndicator()
                        : Text(
                            "ثبت نظر",
                            style: AppTextStyle.subTitle.copyWith(
                              color: Colors.white,
                            ),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
