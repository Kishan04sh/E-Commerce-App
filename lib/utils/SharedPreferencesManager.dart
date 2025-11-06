import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesManager {
  static SharedPreferencesManager? _instance;
  static SharedPreferences? _prefs;

  SharedPreferencesManager._();

  static Future<SharedPreferencesManager> getInstance() async {
    if (_instance == null) {
      _instance = SharedPreferencesManager._();
      _prefs = await SharedPreferences.getInstance();
    }
    return _instance!;
  }

  Future<bool> isLoggedIn() async {
    return _prefs!.getBool('isLoggedIn') ?? false;
  }

  Future<String?> getUserEmail() async {
    return _prefs!.getString('user_email');
  }

  Future<String?> getUserId() async {
    return _prefs!.getString('user_id');
  }

  Future<String?> getUserName() async {
    return _prefs!.getString('user_name');
  }

  Future<String?> getProfileImagePath() async {
    return _prefs!.getString('profile_url_path');
  }

  Future<void> setLoggedIn(bool value) async {
    await _prefs!.setBool('isLoggedIn', value);
  }

  Future<void> setUserEmail(String? email) async {
    await _prefs!.setString('user_email', email ?? '');
  }

  Future<void> setUserId(String? userId) async {
    await _prefs!.setString('user_id', userId ?? '');
  }

  Future<void> setUserName(String? userName) async {
    await _prefs!.setString('user_name', userName ?? '');
  }

  Future<void> setProfileImagePath(String? imagePath) async {
    await _prefs!.setString('profile_url_path', imagePath ?? '');
  }

// Add other methods to set other SharedPreferences data as needed
}
