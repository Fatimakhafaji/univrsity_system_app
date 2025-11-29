import 'package:shared_preferences/shared_preferences.dart';
export 'cache_keys.dart';

class CacheHelper {
  static late SharedPreferences preferences;
  static bool _isInitialized = false;

  static Future<void> init() async {
    preferences = await SharedPreferences.getInstance();
    _isInitialized = true;
  }

  static bool isInitialized() {
    return _isInitialized;
  }

  static dynamic getData({required String key}) {
    if (!_isInitialized) {
      throw Exception('CacheHelper لم يتم تهيئته بعد. استدعِ init() أولاً.');
    }
    dynamic value = preferences.get(key);
    print('Retrieved from CacheHelper for key "$key": $value');
    return value;
    //return preferences.get(key);
  } /* => preferences.get(key);*/

  static Future<bool> removeData({required String key}) async {
    if (!_isInitialized) {
      throw Exception('CacheHelper لم يتم تهيئته بعد. استدعِ init() أولاً.');
    }
    return await preferences.remove(key);
  } /*=> preferences.remove(key);*/

  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (!_isInitialized) {
      throw Exception('CacheHelper لم يتم تهيئته بعد. استدعِ init() أولاً.');
    }
    if (value is int) return await preferences.setInt(key, value);
    if (value is double) return await preferences.setDouble(key, value);
    if (value is bool) return await preferences.setBool(key, value);
    if (value is List<String>) {
      return await preferences.setStringList(key, value);
    }
    return await preferences.setString(key, value);
  }
}
