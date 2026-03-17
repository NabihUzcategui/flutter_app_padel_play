import 'package:equatable/equatable.dart';

import '../../../../core/enums/padel_enums.dart';
import '../../domain/entities/match_score.dart';
import '../../domain/entities/team.dart';

/// Base class for match states.
sealed class MatchState extends Equatable {
  const MatchState();

  @override
  List<Object?> get props => [];
}

/// Initial state — waiting for match setup.
class MatchInitial extends MatchState {
  const MatchInitial();
}

/// Match is in progress.
class MatchInProgress extends MatchState {
  final Team team1;
  final Team team2;
  final MatchScore score;

  const MatchInProgress({
    required this.team1,
    required this.team2,
    required this.score,
  });

  @override
  List<Object?> get props => [team1, team2, score];
}

/// Match has finished.
class MatchFinished extends MatchState {
  final Team team1;
  final Team team2;
  final MatchScore finalScore;
  final TeamSide winner;

  const MatchFinished({
    required this.team1,
    required this.team2,
    required this.finalScore,
    required this.winner,
  });

  Team get winningTeam => winner == TeamSide.team1 ? team1 : team2;

  @override
  List<Object?> get props => [team1, team2, finalScore, winner];
}
