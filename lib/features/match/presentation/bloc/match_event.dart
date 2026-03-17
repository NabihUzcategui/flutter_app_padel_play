import 'package:equatable/equatable.dart';

import '../../../../core/enums/padel_enums.dart';
import '../../domain/entities/team.dart';

/// Base class for match events.
sealed class MatchEvent extends Equatable {
  const MatchEvent();

  @override
  List<Object?> get props => [];
}

/// Start the match with the configured teams and initial server.
class SetupMatchEvent extends MatchEvent {
  final Team team1;
  final Team team2;
  final TeamSide initialServer;

  const SetupMatchEvent({
    required this.team1,
    required this.team2,
    this.initialServer = TeamSide.team1,
  });

  @override
  List<Object?> get props => [team1, team2, initialServer];
}

/// Score a point for the given team.
class ScorePointEvent extends MatchEvent {
  final TeamSide team;

  const ScorePointEvent({required this.team});

  @override
  List<Object?> get props => [team];
}

/// Undo the last scored point.
class UndoLastPointEvent extends MatchEvent {
  const UndoLastPointEvent();
}

/// Reset the match entirely.
class ResetMatchEvent extends MatchEvent {
  const ResetMatchEvent();
}
