class Usuario {
  final int id;
  final String usuario;
  final String nombre;
  final String email;

  Usuario({
    required this.id,
    required this.usuario,
    required this.nombre,
    required this.email,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      usuario: json['usuario'],
      nombre: json['nombre'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'usuario': usuario,
      'nombre': nombre,
      'email': email,
    };
  }
}