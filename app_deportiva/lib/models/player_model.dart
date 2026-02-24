
class PlayerModel {
  int id;
  String nombre;
  int numero;
  // Relación simple
  int teamId;
  int goles;
  int amarillas;
  int rojas;
  DateTime createdAt;

  PlayerModel({
    this.id = 0,
    required this.nombre,
    this.numero = 0,
    required this.teamId,
    this.goles = 0,
    this.amarillas = 0,
    this.rojas = 0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'numero': numero,
        'teamId': teamId,
        'goles': goles,
        'amarillas': amarillas,
        'rojas': rojas,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PlayerModel.fromJson(Map<String, dynamic> json) {
    return PlayerModel(
      id: json['id'] as int,
      nombre: json['nombre'] as String,
      numero: json['numero'] as int,
      teamId: json['teamId'] as int,
      goles: json['goles'] as int,
      amarillas: json['amarillas'] as int,
      rojas: json['rojas'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
