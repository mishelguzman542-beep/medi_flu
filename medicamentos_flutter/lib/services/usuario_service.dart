// 📍 lib/services/usuario_service.dart
// 🔷 SERVICIO DE USUARIO - Autenticación y gestión de usuarios

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medicamentos_flutter/models/usuario.dart';
import 'package:medicamentos_flutter/services/api_service.dart';

class UsuarioService {
  // ==========================================
  // 1. LOGIN
  // ==========================================

  /// 🔐 Inicia sesión con usuario y contraseña
  Future<Usuario?> login(String usuario, String password) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/usuarios/login"),
        headers: ApiConfig.headers,
        body: jsonEncode({
          'usuario': usuario,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Usuario.fromJson(data['usuario']);
      }
      return null;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 2. OBTENER TODOS LOS USUARIOS
  // ==========================================

  /// 📥 Obtiene todos los usuarios (solo admin)
  Future<List<Usuario>> obtenerUsuarios() async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/usuarios"),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final List data = jsonResponse['data'];
        return data.map((e) => Usuario.fromJson(e)).toList();
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 3. OBTENER USUARIO POR ID
  // ==========================================

  /// 📥 Obtiene un usuario por su ID
  Future<Usuario?> obtenerUsuarioPorId(int id) async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/usuarios/$id"),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return Usuario.fromJson(jsonResponse['data']);
      }
      return null;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 4. CREAR USUARIO
  // ==========================================

  /// 📤 Crea un nuevo usuario
  Future<bool> crearUsuario(Usuario usuario) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/usuarios"),
        headers: ApiConfig.headers,
        body: jsonEncode(usuario.toJson()),
      );

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 5. ACTUALIZAR USUARIO
  // ==========================================

  /// ✏️ Actualiza un usuario existente
  Future<bool> actualizarUsuario(int id, Usuario usuario) async {
    try {
      final response = await http.put(
        Uri.parse("${ApiConfig.baseUrl}/usuarios/$id"),
        headers: ApiConfig.headers,
        body: jsonEncode(usuario.toJson()),
      );

      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 6. ELIMINAR USUARIO
  // ==========================================

  /// 🗑️ Elimina un usuario
  Future<bool> eliminarUsuario(int id) async {
    try {
      final response = await http.delete(
        Uri.parse("${ApiConfig.baseUrl}/usuarios/$id"),
        headers: ApiConfig.headers,
      );

      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}