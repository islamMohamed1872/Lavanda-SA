import 'package:lavanda/services/storage/cache_helper.dart';

import '../models/user_model.dart';

class SessionManager {
  static final SessionManager _instance = SessionManager._internal();
  factory SessionManager() => _instance;
  SessionManager._internal();

  static const String _userKey = "CACHED_USER";

  UserModel? currentUser;

  bool get isLoggedIn => currentUser != null;

  /// 🔥 Call once at app start
  Future<void> loadSession() async {
    final data = await CacheHelper.getData(key: _userKey);

    if (data != null) {
      currentUser = UserModel.fromJson(Map<String, dynamic>.from(data));
    }
  }

  /// 🔥 When login succeeds
  Future<void> setUser(UserModel user) async {
    currentUser = user;

    await CacheHelper.saveData(
      key: _userKey,
      value: user.toJson(),
    );
  }

  /// 🔥 On logout
  Future<void> clearSession() async {
    currentUser = null;
    await CacheHelper.deleteData(key: _userKey);
  }
}
