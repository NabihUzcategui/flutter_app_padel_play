import '../../domain/entities/player.dart';

/// Data model for [Player] with JSON serialization for future backend.
class PlayerModel {
  final String id;
  final String name;

  const PlayerModel({
    required this.id,
    required this.name,
  });

  factory PlayerModel.fromJson(Map<String, dynamic> json) {
    return PlayerModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  Player toEntity() => Player(id: id, name: name);

  factory PlayerModel.fromEntity(Player player) {
    return PlayerModel(id: player.id, name: player.name);
  }
}
