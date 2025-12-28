class AuthInfo {
  final String? accessToken;
  final String? refreshToken;
  final String? email;

  AuthInfo({this.accessToken, this.refreshToken, this.email});

  factory AuthInfo.fromJson(Map<String, dynamic> element) {
    return AuthInfo(
      accessToken: element['access_token'],
      refreshToken: element['refresh_token'],
    );
  }

  AuthInfo copyWith({
    String? accessToken,
    String? refreshToken,
    String? email,
  }) {
    return AuthInfo(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      email: email ?? this.email,
    );
  }
}
