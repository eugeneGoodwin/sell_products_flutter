import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceProvider {
  final SharedPreferences pref;
  static const String _PREF_TOKEN = "token";
  static const String _PREF_ORDER = "order_id";
  static const String _PREF_USER = "user_id";

  SharedPreferenceProvider({required this.pref});

  void clear() => pref.clear();

  Future<bool> saveUserId(String userId) => pref.setString(_PREF_USER, userId);

  String getUserId() {
    String userId = pref.getString(_PREF_USER) ?? "";
    return userId;
  }

   void saveToken(String token) => pref.setString(_PREF_TOKEN, token);

  String getToken() {
    String token = pref.getString(_PREF_TOKEN) ?? "";
    return token;
  }

   void saveOrderId(String orderId) => pref.setString(_PREF_ORDER, orderId);

  String getOrderId() {
    String orderId = pref.getString(_PREF_ORDER) ?? "";
    return orderId;
  }
}