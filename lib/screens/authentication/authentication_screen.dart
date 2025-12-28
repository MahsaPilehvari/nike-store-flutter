import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/gen/assets.gen.dart';
import 'package:nike_store/resources/app_colors.dart';
import 'package:nike_store/resources/app_strings.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/authentication/bloc/authentication_bloc.dart';
import 'package:nike_store/widgets/app_text_field.dart';

class AuthenticationScreen extends StatelessWidget {
  AuthenticationScreen({super.key});

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.authBackground,
          body: BlocProvider(
            create: (context) {
              final AuthenticationBloc bloc = AuthenticationBloc(
                authRepository,
              );
              bloc.add(LoadAuthScreen());
              return bloc;
            },
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Center(
                  child: BlocConsumer<AuthenticationBloc, AuthenticationState>(
                    buildWhen: (previous, current) {
                      return current is AuthenticationLoading ||
                          current is AuthenticationError ||
                          current is AuthenticationInitial;
                    },
                    builder: (context, state) {
                      return Column(
                        children: [
                          SizedBox(height: 40),
                          Image.asset(
                            Assets.images.nikeLogo.path,
                            color: AppColors.onAuthBackground,
                            width: 120,
                          ),
                          SizedBox(height: 34),
                          Text(
                            state.isLogIn
                                ? AppStrings.welcome
                                : AppStrings.register,
                            style: AppTextStyle.title.copyWith(
                              color: AppColors.onAuthBackground,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            state.isLogIn
                                ? AppStrings.enterYourAccount
                                : AppStrings.enterRegistryData,
                            style: AppTextStyle.subTitle.copyWith(
                              color: AppColors.onAuthBackground,
                            ),
                          ),
                          SizedBox(height: 34),
                          AppTextField(
                            width: size.width * .8,
                            height: size.height / 9,
                            style: TextStyle(
                              color: const Color.fromARGB(255, 210, 210, 210),
                            ),
                            controller: emailController,
                            label: "ایمیل",
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'لطفا ایمیل را وارد کنید';
                              }
                              return null;
                            },
                          ),

                          _PasswordTextField(controller: passwordController),
                          SizedBox(
                            width: size.width * .8,
                            child: ElevatedButton(
                              style: ButtonStyle(
                                shape: WidgetStatePropertyAll(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  BlocProvider.of<AuthenticationBloc>(
                                    context,
                                  ).add(
                                    AuthButtonIsClicked(
                                      username: emailController.text,
                                      password: passwordController.text,
                                    ),
                                  );
                                }
                              },
                              child: state is AuthenticationLoading
                                  ? CupertinoActivityIndicator()
                                  : Text(
                                      state.isLogIn
                                          ? AppStrings.enter
                                          : AppStrings.register,
                                      style: AppTextStyle.subTitle,
                                    ),
                            ),
                          ),
                          SizedBox(height: 8),
                          GestureDetector(
                            onTap: () {
                              BlocProvider.of<AuthenticationBloc>(
                                context,
                              ).add(AuthTextIsClicked());
                            },
                            child: Text(
                              state.isLogIn
                                  ? AppStrings.notHavingAccount
                                  : AppStrings.havingAccount,
                              style: AppTextStyle.caption.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.grey,
                              ),
                            ),
                          ),
                          state.isLogIn
                              ? TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    AppStrings.passwordRecovery,
                                    style: AppTextStyle.caption.copyWith(
                                      color: AppColors.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.primary,
                                    ),
                                  ),
                                )
                              : SizedBox.shrink(),
                        ],
                      );
                    },
                    listener:
                        (BuildContext context, AuthenticationState state) {
                          if (state is AuthenticationSuccess) {
                            Navigator.of(context).pop();
                          } else if (state is AuthenticationError) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  248,
                                  245,
                                  244,
                                ),
                                content: Text(
                                  state.message,
                                  style: AppTextStyle.body,
                                ),
                              ),
                            );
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

class _PasswordTextField extends StatefulWidget {
  final TextEditingController controller;
  const _PasswordTextField({required this.controller});

  @override
  State<_PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<_PasswordTextField> {
  bool obscureText = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return AppTextField(
      width: size.width * .8,
      height: size.height / 9,
      style: TextStyle(color: const Color.fromARGB(255, 210, 210, 210)),
      controller: widget.controller,
      keyboardType: TextInputType.visiblePassword,
      obscureText: obscureText,
      label: "رمز عبور",
      icon: IconButton(
        onPressed: () {
          setState(() {
            obscureText = !obscureText;
          });
        },
        icon: obscureText
            ? Icon(
                CupertinoIcons.eye_slash,
                color: AppColors.onAuthBackground.withAlpha(200),
              )
            : Icon(
                CupertinoIcons.eye,
                color: AppColors.onAuthBackground.withAlpha(200),
              ),
      ),
      validator: (value) {
        if (value!.length < 6) {
          return 'رمز عبور باید حداقل ۶ کاراکتر باشد';
        }
        return null;
      },
    );
  }
}
