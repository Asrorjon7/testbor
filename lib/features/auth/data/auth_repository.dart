import 'package:test_bor_app/core/storage/secure_storage.dart';
import 'package:test_bor_app/features/widget/utils.dart';

import 'aut_service.dart';
import 'auth_model.dart';

class AuthRepository {
  final AuthService service;

  AuthRepository(this.service);

  Future<void> initAnonymous() async {
    final data = await service.anonymousToken();

    await SecureStorage.saveAnonymous(data!["token"], data["refreshToken"]);
    // await SecureStorage.sav(data["refreshToken"]);
  }

  Future<bool> requestOtp(String phone) async {
    final token = await SecureStorage.getAccess();

    if (token == null) {
      throw Exception("Token topilmadi");
    }

    return await service.requestOtp(phone: phoneForServer(phone), token: token);
  }

  Future<AuthModel> loginOrSignup({
    required String phone,
    required String pinCode,
  }) async {
    final auth = await service.loginOrSignup(
      phone: phoneForServer(phone),
      pinCode: pinCode,
    );
    await SecureStorage.saveAuthenticated(auth.token, auth.refreshToken);
    return auth;
  }
}
