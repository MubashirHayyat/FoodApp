/// Application-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Food App';
  static const String appVersion = '1.0.0';

  // API & Data
  static const String baseUrl = 'https://api.foodapp.com';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Storage Keys
  static const String cartKey = 'cart';
  static const String favoritesKey = 'favorites';
  static const String themeKey = 'theme_mode';
  static const String userKey = 'user';

  // Pagination
  static const int itemsPerPage = 20;
  static const int featuredItemsCount = 5;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 400);
  static const Duration longAnimationDuration = Duration(milliseconds: 600);

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double defaultSpacing = 8.0;
}

