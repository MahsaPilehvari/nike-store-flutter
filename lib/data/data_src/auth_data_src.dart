import 'package:dio/dio.dart';
import 'package:nike_store/data/endpoints.dart';
import 'package:nike_store/data/model/auth_info.dart';
import 'package:nike_store/resources/constants.dart';
import 'package:nike_store/utilities/http_response_validator.dart';

abstract class IAuthDataSrc {
  Future<AuthInfo> logIn(String username, String password);
  Future<AuthInfo> signUp(String username, String password);
  Future<AuthInfo> refreshToken(String refreshToken);
}

class AuthRemoteDataSrc implements IAuthDataSrc {
  final Dio httpClient;
  AuthRemoteDataSrc(this.httpClient);

  @override
  Future<AuthInfo> logIn(String username, String password) async {
    final response = await httpClient.post(
      EndPoints.signInUrl,
      data: {
        "grant_type": "password",
        "client_id": 2,
        "client_secret": Constants.clientSecret,
        "username": username,
        "password": password,
      },
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    final AuthInfo authInfo = AuthInfo.fromJson(response.data);
    return authInfo.copyWith(email: username);
  }

  @override
  Future<AuthInfo> refreshToken(String refreshToken) async {
    final response = await httpClient.post(
      EndPoints.refreshTokenUrl,
      data: {
        "grant_type": "refresh_token",
        "client_id": 2,
        "client_secret": Constants.clientSecret,
        "refresh_token": refreshToken,
      },
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    return AuthInfo.fromJson(response.data);
  }

  @override
  Future<AuthInfo> signUp(String username, String password) async {
    final response = await httpClient.post(
      EndPoints.registerUrl,
      data: {"email": username, "password": password},
    );
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    final AuthInfo authInfo = AuthInfo.fromJson(response.data);
    return authInfo.copyWith(email: username);
  }
}
