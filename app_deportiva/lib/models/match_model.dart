import 'models.dart';

enum MatchStatus { programado, jugado, cancelado }

enum MatchDecisionType { tiempoRegular, penales }

class MatchModel {
  int id;
  Categoria categoria;
  int homeTeamId;
  int awayTeamId;
  int fieldId;
  DateTime fechaHora;
  MatchStatus status;
  int homeGoals;
  int awayGoals;
  MatchDecisionType decisionType;
  int homePen;
  int awayPen;
  DateTime createdAt;

  MatchModel({
    this.id = 0,
    required this.categoria,
    required this.homeTeamId,
    required this.awayTeamId,
    required this.fieldId,
    required this.fechaHora,
    this.status = MatchStatus.programado,
    this.homeGoals = 0,
    this.awayGoals = 0,
    this.decisionType = MatchDecisionType.tiempoRegular,
    this.homePen = 0,
    this.awayPen = 0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'categoria': categoria.toString(),
        'homeTeamId': homeTeamId,
        'awayTeamId': awayTeamId,
        'fieldId': fieldId,
        'fechaHora': fechaHora.toIso8601String(),
        'status': status.toString(),
        'homeGoals': homeGoals,
        'awayGoals': awayGoals,
        'decisionType': decisionType.toString(),
        'homePen': homePen,
        'awayPen': awayPen,
        'createdAt': createdAt.toIso8601String(),
      };

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] as int,
      categoria: Categoria.values.firstWhere(
          (c) => c.toString() == json['categoria'] as String,
          orElse: () => Categoria.a),
      homeTeamId: json['homeTeamId'] as int,
      awayTeamId: json['awayTeamId'] as int,
      fieldId: json['fieldId'] as int,
      fechaHora: DateTime.parse(json['fechaHora'] as String),
      status: MatchStatus.values.firstWhere(
          (s) => s.toString() == json['status'] as String,
          orElse: () => MatchStatus.programado),
      homeGoals: json['homeGoals'] as int,
      awayGoals: json['awayGoals'] as int,
      decisionType: MatchDecisionType.values.firstWhere(
          (d) => d.toString() == json['decisionType'] as String,
          orElse: () => MatchDecisionType.tiempoRegular),
      homePen: json['homePen'] as int,
      awayPen: json['awayPen'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
