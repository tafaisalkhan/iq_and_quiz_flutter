class AppConfig {
  AppConfig._();

  /// Whether user authentication is required at startup.
  /// If set to true, the SplashScreen will route to LoginScreen.
  /// If set to false, the SplashScreen will route directly to MainShell.
  static const bool enableLogin = true;

  /// Whether social logins (Google, Apple) are shown on the LoginScreen.
  /// Only relevant if [enableLogin] is true.
  static const bool enableSocialLogin = true;

  /// Whether to use real Firebase Auth and Firestore Database services.
  /// If false, the app will run entirely on simulated mock local implementations.
  static const bool enableFirebase = false;

  /// Whether to enable advertisements globally across all screens.
  static const bool enableAds = true;
}
