// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medicamentos_flutter/models/usuario.dart';
import 'package:medicamentos_flutter/models/medicamento.dart';

class ApiService {
  static const String baseUrl = "http://192.168.1.3:3000/api"; // Cambia según tu caso

  // ==========================
  // LOGIN
  // ==========================

  Future<Usuario?> login(String usuario, String password) async {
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

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Usuario.fromJson(data['usuario']);
    }

    return null;
  }

  // ==========================
  // OBTENER MEDICAMENTOS (CORREGIDO)
  // ==========================

  Future<List<Medicamento>> obtenerMedicamentos() async {
    final response = await http.get(
      Uri.parse("$baseUrl/medicamentos"),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      
      // 🔥 ACCEDEMOS A "data" que es donde están los medicamentos
      if (jsonResponse['success'] == true && jsonResponse['data'] != null) {
        final List data = jsonResponse['data'];
        return data.map((e) => Medicamento.fromJson(e)).toList();
      } else {
        return [];
      }
    }

    throw Exception("Error al obtener medicamentos");
  }

  // ==========================
  // CREAR MEDICAMENTO
  // ==========================

  Future<bool> crearMedicamento(Medicamento medicamento) async {
    final response = await http.post(
      Uri.parse("$baseUrl/medicamentos"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(medicamento.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      return jsonResponse['success'] == true;
    }

    return false;
  }

  // ==========================
  // ACTUALIZAR MEDICAMENTO
  // ==========================

  Future<bool> actualizarMedicamento(int id, Medicamento medicamento) async {
    final response = await http.put(
      Uri.parse("$baseUrl/medicamentos/$id"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(medicamento.toJson()),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      return jsonResponse['success'] == true;
    }

    return false;
  }

  // ==========================
  // ELIMINAR MEDICAMENTO
  // ==========================

  Future<bool> eliminarMedicamento(int id) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/medicamentos/$id"),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      return jsonResponse['success'] == true;
    }

    return false;
  }
}