// lib/models/medicamento.dart
class Medicamento {
  int? id;
  String nombre;
  String descripcion;
  double precio;
  int stock;
  String fechaCaducidad;

  Medicamento({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.stock,
    required this.fechaCaducidad,
  });

  factory Medicamento.fromJson(Map<String, dynamic> json) {
    // 🔥 CONVERTIR PRECIO CORRECTAMENTE (puede venir como String o num)
    double precioDouble = 0.0;
    if (json['precio'] is String) {
      precioDouble = double.parse(json['precio'] as String); // ✅ Convierte String a double
    } else if (json['precio'] is num) {
      precioDouble = (json['precio'] as num).toDouble(); // ✅ Convierte num a double
    }

    // 🔥 FORMATEAR FECHA
    String fecha = json['fechacaducidad'] ?? json['fechaCaducidad'] ?? '';
    if (fecha is DateTime) {
      fecha = (fecha as DateTime).toIso8601String().split('T').first;
    } else if (fecha is String && fecha.contains('T')) {
      fecha = fecha.split('T').first;
    }

    return Medicamento(
      id: json['id'],
      nombre: json['nombre'] ?? '',
      descripcion: json['descripcion'] ?? '',
      precio: precioDouble,
      stock: json['stock'] is String 
          ? int.parse(json['stock'] as String)  // ✅ Si viene como String
          : (json['stock'] ?? 0) as int,        // ✅ Si viene como int
      fechaCaducidad: fecha,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'stock': stock,
      'fechaCaducidad': fechaCaducidad,
    };
  }

  // ✅ MÉTODO PARA FORMATEAR FECHA
  String get fechaFormateada {
    try {
      final parts = fechaCaducidad.split('-');
      if (parts.length == 3) {
        return '${parts[2]}/${parts[1]}/${parts[0]}';
      }
      return fechaCaducidad;
    } catch (e) {
      return fechaCaducidad;
    }
  }
}