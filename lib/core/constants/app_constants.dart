class AppConstants {
  AppConstants._();

  static const String appName = 'ICAD AI Mentor';
  static const String appVersion = '1.0.0';

  static const String baseUrl = 'https://dev.virtualicad.com';
  static const String apiBaseUrl = '$baseUrl/api';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
}
