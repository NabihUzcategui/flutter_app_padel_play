import '../../domain/entities/team.dart';
import 'player_model.dart';

/// Data model for [Team] with JSON serialization for future backend.
class TeamModel {
  final String name;
  final PlayerModel player1;
  final PlayerModel player2;

  const TeamModel({
    required this.name,
    required this.player1,
    required this.player2,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      name: json['name'] as String,
      player1: PlayerModel.fromJson(json['player1'] as Map<String, dynamic>),
      player2: PlayerModel.fromJson(json['player2'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'player1': player1.toJson(),
      'player2': player2.toJson(),
    };
  }

  Team toEntity() => Team(
        name: name,
        player1: player1.toEntity(),
        player2: player2.toEntity(),
      );

  factory TeamModel.fromEntity(Team team) {
    return TeamModel(
      name: team.name,
      player1: PlayerModel.fromEntity(team.player1),
      player2: PlayerModel.fromEntity(team.player2),
    );
  }
}
