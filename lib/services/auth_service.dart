import '../models/user_model.dart';
import 'storage_service.dart';

class AuthService {
  static Future<void> login(UserModel user) async {
    await StorageService.saveUser(user.toJson());
  }

  static Future<UserModel?> getUser() async {
    final data = await StorageService.getUser();
    if (data == null) return null;
    return UserModel.fromJson(data);
  }

  static Future<void> logout() async {
    await StorageService.logout();
  }
}