import 'models.dart';

enum SanctionType { partidos, meses, indefinida }

class SanctionModel {
  int id;
  // Puede ser sanción a jugador o a equipo
  int? playerId;
  int? teamId;
  Categoria categoria;
  SanctionType type;
  int? partidosCount;
  int? mesesCount;
  DateTime startDate;
  DateTime? endDate;
  String motivo;
  DateTime createdAt;

  SanctionModel({
    this.id = 0,
    this.playerId,
    this.teamId,
    required this.categoria,
    required this.type,
    this.partidosCount,
    this.mesesCount,
    required this.startDate,
    this.endDate,
    this.motivo = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'playerId': playerId,
        'teamId': teamId,
        'categoria': categoria.toString(),
        'type': type.toString(),
        'partidosCount': partidosCount,
        'mesesCount': mesesCount,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate?.toIso8601String(),
        'motivo': motivo,
        'createdAt': createdAt.toIso8601String(),
      };

  factory SanctionModel.fromJson(Map<String, dynamic> json) {
    return SanctionModel(
      id: json['id'] as int,
      playerId: json['playerId'] as int?,
      teamId: json['teamId'] as int?,
      categoria: Categoria.values.firstWhere(
          (c) => c.toString() == json['categoria'] as String,
          orElse: () => Categoria.a),
      type: SanctionType.values.firstWhere(
          (t) => t.toString() == json['type'] as String,
          orElse: () => SanctionType.partidos),
      partidosCount: json['partidosCount'] as int?,
      mesesCount: json['mesesCount'] as int?,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'] as String)
          : null,
      motivo: json['motivo'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
