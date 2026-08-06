/// Non-UI constants: config values, keys, timeouts, etc.
class AppConstants {
  AppConstants._();

  /// Base URL for the backend API. Override per environment.
  static const String apiBaseUrl = 'https://api.olikart.example.com';

  static const Duration networkTimeout = Duration(seconds: 30);

  // SharedPreferences keys.
  static const String prefsCartKey = 'olikart.cart';
}
