import 'package:equatable/equatable.dart';

/// Represents a single player in the match.
class Player extends Equatable {
  final String id;
  final String name;

  const Player({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}
