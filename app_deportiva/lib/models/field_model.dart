
class FieldModel {
  int id;
  String nombre; // Campo 1, Campo 2...
  String? descripcion;
  DateTime createdAt;

  FieldModel({
    this.id = 0,
    required this.nombre,
    this.descripcion,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'descripcion': descripcion,
        'createdAt': createdAt.toIso8601String(),
      };

  factory FieldModel.fromJson(Map<String, dynamic> json) {
    return FieldModel(
      id: json['id'] as int,
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
