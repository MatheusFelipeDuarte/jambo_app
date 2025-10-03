class AppConstants {
  // Configurações da aplicação
  static const String appName = 'Jambo App';
  static const String appVersion = '1.0.0';
  
  // Timeouts
  static const int connectionTimeout = 30000; // 30 segundos
  static const int receiveTimeout = 30000; // 30 segundos
  
  // Limites
  static const int maxRetryAttempts = 3;
  static const int pageSize = 20;
  
  // Keys para SharedPreferences
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'theme_mode';
  
  // Construtor privado para evitar instanciação
  AppConstants._();
}