import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {

  static const String baseUrl = "http://192.168.0.107:3000/api";

  Future<Map<String, dynamic>> login(
    String usuario,
    String password,
  ) async {

    final response = await http.post(
      Uri.parse("$baseUrl/usuarios/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "usuario": usuario,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }
}