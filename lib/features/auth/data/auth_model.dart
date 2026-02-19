class AuthModel {
  final String token;
  final String refreshToken;

  AuthModel({
    required this.token,
    required this.refreshToken,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      token: json["token"],
      refreshToken: json["refreshToken"],
    );
  }
}