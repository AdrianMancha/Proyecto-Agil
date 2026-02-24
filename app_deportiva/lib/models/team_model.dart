import 'models.dart';

class TeamModel {
  int id;
  String nombre;
  Categoria categoria;
  // Encargado del equipo (usuario)
  int? ownerUserId;
  DateTime createdAt;

  TeamModel({
    this.id = 0,
    required this.nombre,
    required this.categoria,
    this.ownerUserId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'categoria': categoria.toString(),
        'ownerUserId': ownerUserId,
        'createdAt': createdAt.toIso8601String(),
      };

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      id: json['id'] as int,
      nombre: json['nombre'] as String,
      categoria: Categoria.values.firstWhere(
          (c) => c.toString() == json['categoria'] as String,
          orElse: () => Categoria.a),
      ownerUserId: json['ownerUserId'] as int?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
