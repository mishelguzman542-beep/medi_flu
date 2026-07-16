// 📍 lib/services/medicamento_service.dart
// 🔷 SERVICIO DE MEDICAMENTO - Gestión de medicamentos

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medicamentos_flutter/models/medicamento.dart';
import 'package:medicamentos_flutter/services/api_service.dart';

class MedicamentoService {
  // ==========================================
  // 1. OBTENER TODOS LOS MEDICAMENTOS
  // ==========================================

  /// 📥 Obtiene todos los medicamentos
  Future<List<Medicamento>> obtenerMedicamentos() async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/medicamentos"),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final List data = jsonResponse['data'];
        return data.map((e) => Medicamento.fromJson(e)).toList();
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 2. OBTENER MEDICAMENTO POR ID
  // ==========================================

  /// 📥 Obtiene un medicamento por su ID
  Future<Medicamento?> obtenerMedicamentoPorId(int id) async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/medicamentos/$id"),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return Medicamento.fromJson(jsonResponse['data']);
      }
      return null;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 3. CREAR MEDICAMENTO
  // ==========================================

  /// 📤 Crea un nuevo medicamento
  Future<bool> crearMedicamento(Medicamento medicamento) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/medicamentos"),
        headers: ApiConfig.headers,
        body: jsonEncode(medicamento.toJson()),
      );

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 4. ACTUALIZAR MEDICAMENTO
  // ==========================================

  /// ✏️ Actualiza un medicamento existente
  Future<bool> actualizarMedicamento(int id, Medicamento medicamento) async {
    try {
      final response = await http.put(
        Uri.parse("${ApiConfig.baseUrl}/medicamentos/$id"),
        headers: ApiConfig.headers,
        body: jsonEncode(medicamento.toJson()),
      );

      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 5. ELIMINAR MEDICAMENTO
  // ==========================================

  /// 🗑️ Elimina un medicamento
  Future<bool> eliminarMedicamento(int id) async {
    try {
      final response = await http.delete(
        Uri.parse("${ApiConfig.baseUrl}/medicamentos/$id"),
        headers: ApiConfig.headers,
      );

      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 6. BUSCAR MEDICAMENTOS
  // ==========================================

  /// 🔍 Busca medicamentos por nombre
  Future<List<Medicamento>> buscarMedicamentos(String query) async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/medicamentos?search=$query"),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final List data = jsonResponse['data'];
        return data.map((e) => Medicamento.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // ==========================================
  // 7. OBTENER MEDICAMENTOS POR STOCK BAJO
  // ==========================================

  /// ⚠️ Obtiene medicamentos con stock bajo (menos de 10)
  Future<List<Medicamento>> obtenerMedicamentosStockBajo() async {
    try {
      final all = await obtenerMedicamentos();
      return all.where((med) => med.stock < 10).toList();
    } catch (e) {
      throw Exception('Error al filtrar medicamentos: $e');
    }
  }
}