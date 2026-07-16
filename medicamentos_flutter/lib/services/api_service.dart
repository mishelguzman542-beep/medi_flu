// 📍 lib/services/api_service.dart
// 🔷 CONFIGURACIÓN BASE PARA TODOS LOS SERVICIOS

class ApiConfig {
  // 🌐 URL del backend
  static const String baseUrl = "http://192.168.1.3:3000/api";
  
  // 📋 Headers para todas las peticiones
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
}