import 'package:my_shopping_app/data/app_constants/AppConstants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static Future<void> setRememberMe(bool value) async {
    await _prefs?.setBool(AppConstants.rememberMe, value);
  }

  static bool getRememberMe() {
    return _prefs?.getBool(AppConstants.rememberMe) ?? false;
  }

  static Future<void> clearAll() async {
    await _prefs?.clear();
  }
}