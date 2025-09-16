class AppConstants {
  // API Configuration
  static const String baseUrl = 'http://localhost:8080/api';
  static const String loginEndpoint = '/auth/login';
  static const String teachersEndpoint = '/teachers';
  static const String coursesEndpoint = '/courses';
  static const String bookingsEndpoint = '/bookings';
  
  // App Configuration
  static const String appName = 'Telesa English';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  
  // Colors
  static const int primaryColor = 0xFF9C0059;
  static const int secondaryColor = 0xFF6B46C1;
  static const int backgroundColor = 0xFFF8FAFC;
  static const int textColor = 0xFF1E293B;
  static const int greyColor = 0xFF64748B;
}
