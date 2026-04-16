import '../models/user_model.dart';
import '../services/storage_service.dart';

class AuthController {
  static Future<void> saveUser(UserModel user) async {
    await StorageService.saveUser(user.toJson());
  }

  static Future<UserModel?> getUser() async {
    final data = await StorageService.getUser();
    if (data == null) return null;
    return UserModel.fromJson(data);
  }
}