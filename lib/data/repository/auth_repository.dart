import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:nike_store/data/data_src/auth_data_src.dart';
import 'package:nike_store/data/model/auth_info.dart';
import 'package:nike_store/resources/shared_preferences_manager.dart';

abstract class IAuthRepository {
  Future<void> logIn(String username, String password);
  Future<void> signUp(String username, String password);
  Future<void> refreshToken();
  Future<void> logOut();
  Future<bool> checkLogInState();
}

class AuthRepository implements IAuthRepository {
  final IAuthDataSrc _iAuthDataSrc;

  AuthRepository(this._iAuthDataSrc);

  static final ValueNotifier<AuthInfo?> authValueNotifier = ValueNotifier(null);

  static Future<void> initialize() async {
    final accessToken = SharedPreferencesManager().getString("access_token");
    final refreshToken = SharedPreferencesManager().getString("refresh_token");
    final email = SharedPreferencesManager().getString("email");

    if (accessToken != null && accessToken.isNotEmpty) {
      authValueNotifier.value = AuthInfo(
        accessToken: accessToken,
        refreshToken: refreshToken,
        email: email,
      );
    }
  }

  @override
  Future<void> logIn(String username, String password) async {
    final AuthInfo authInfo = await _iAuthDataSrc.logIn(username, password);
    authValueNotifier.value = authInfo;

    SharedPreferencesManager().saveString(
      "access_token",
      authInfo.accessToken!,
    );
    SharedPreferencesManager().saveString(
      "refresh_token",
      authInfo.refreshToken!,
    );
    SharedPreferencesManager().saveString("email", authInfo.email!);
  }

  @override
  Future<void> refreshToken() async {
    if (authValueNotifier.value != null) {
      final AuthInfo authInfo = await _iAuthDataSrc.refreshToken(
        authValueNotifier.value!.refreshToken!,
      );

      authValueNotifier.value = authInfo.copyWith(
        email: authValueNotifier.value!.email,
      );

      SharedPreferencesManager().saveString(
        "access_token",
        authInfo.accessToken!,
      );
      SharedPreferencesManager().saveString(
        "refresh_token",
        authInfo.refreshToken!,
      );

      SharedPreferencesManager().saveString("email", authInfo.email!);
    }
  }

  @override
  Future<void> signUp(String username, String password) async {
    final AuthInfo authInfo = await _iAuthDataSrc.signUp(username, password);
    authValueNotifier.value = authInfo;
    SharedPreferencesManager().saveString(
      "access_token",
      authInfo.accessToken!,
    );
    SharedPreferencesManager().saveString(
      "refresh_token",
      authInfo.refreshToken!,
    );

    SharedPreferencesManager().saveString("email", authInfo.email!);
  }

  @override
  Future<void> logOut() async {
    SharedPreferencesManager().remove("access_token");
    SharedPreferencesManager().remove("refresh");
    SharedPreferencesManager().remove("email");
    authValueNotifier.value = null;
  }

  @override
  Future<bool> checkLogInState() async {
    if (SharedPreferencesManager().getString("access_token") != null) {
      return true;
    }
    return false;
  }
}

final AuthRepository authRepository = AuthRepository(AuthRemoteDataSrc(Dio()));
