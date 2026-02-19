import 'package:test_bor_app/features/profile/data/profile_model.dart';
import 'package:test_bor_app/features/profile/data/profile_service.dart';
import '../../../core/storage/secure_storage.dart';

class ProfileRepository {
  final ProfileService service;

  ProfileRepository(this.service);

  Future<ProfileModel> getProfile() async {
    final token = await SecureStorage.getAccess();
    if (token == null) {
      throw Exception("Token topilmadi");
    }
    return await service.getProfile(token);
  }
}
