import 'dart:io';

class ApiConfig {
  static String get baseUrl {
    // For Android emulator
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:4000/api/v1';
    }
    // For iOS simulator and web
    else {
      return 'http://localhost:4000/api/v1';
    }
  }
}
