import 'package:equatable/equatable.dart';

import 'player.dart';

/// Represents a team of two players.
class Team extends Equatable {
  final String name;
  final Player player1;
  final Player player2;

  const Team({
    required this.name,
    required this.player1,
    required this.player2,
  });

  @override
  List<Object?> get props => [name, player1, player2];
}
