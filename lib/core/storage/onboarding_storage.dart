import 'package:shared_preferences/shared_preferences.dart';

class OnboardingStorage {
  static const String key = "onboarding_seen";

  static Future<void> setSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, true);
  }

  static Future<bool> hasSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? false;
  }
}
