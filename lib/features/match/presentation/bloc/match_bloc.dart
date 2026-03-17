import 'package:flutter_bloc/flutter_bloc.dart';


import '../../domain/entities/match_score.dart';
import '../../domain/logic/match_rules.dart';
import 'match_event.dart';
import 'match_state.dart';

/// BLoC that manages match state by delegating scoring logic to [MatchRules].
class MatchBloc extends Bloc<MatchEvent, MatchState> {
  /// History stack for undo support.
  final List<MatchScore> _scoreHistory = [];

  MatchBloc() : super(const MatchInitial()) {
    on<SetupMatchEvent>(_onSetupMatch);
    on<ScorePointEvent>(_onScorePoint);
    on<UndoLastPointEvent>(_onUndoLastPoint);
    on<ResetMatchEvent>(_onResetMatch);
  }

  void _onSetupMatch(SetupMatchEvent event, Emitter<MatchState> emit) {
    final initialScore = MatchScore(
      servingTeam: event.initialServer,
      servingPlayerIndex: 0,
    );
    _scoreHistory.clear();
    _scoreHistory.add(initialScore);

    emit(MatchInProgress(
      team1: event.team1,
      team2: event.team2,
      score: initialScore,
    ));
  }

  void _onScorePoint(ScorePointEvent event, Emitter<MatchState> emit) {
    final currentState = state;
    if (currentState is! MatchInProgress) return;

    final newScore = MatchRules.scorePoint(currentState.score, event.team);
    _scoreHistory.add(newScore);

    // Check if match is won
    if (MatchRules.isMatchWon(newScore)) {
      final winner = MatchRules.getWinner(newScore)!;
      emit(MatchFinished(
        team1: currentState.team1,
        team2: currentState.team2,
        finalScore: newScore,
        winner: winner,
      ));
      return;
    }

    emit(MatchInProgress(
      team1: currentState.team1,
      team2: currentState.team2,
      score: newScore,
    ));
  }

  void _onUndoLastPoint(UndoLastPointEvent event, Emitter<MatchState> emit) {
    // Handle undo from finished state
    if (state is MatchFinished) {
      final finishedState = state as MatchFinished;
      if (_scoreHistory.length > 1) {
        _scoreHistory.removeLast();
        emit(MatchInProgress(
          team1: finishedState.team1,
          team2: finishedState.team2,
          score: _scoreHistory.last,
        ));
      }
      return;
    }

    final currentState = state;
    if (currentState is! MatchInProgress) return;

    // Need at least 2 entries (initial + at least one point) to undo
    if (_scoreHistory.length <= 1) return;

    _scoreHistory.removeLast();
    emit(MatchInProgress(
      team1: currentState.team1,
      team2: currentState.team2,
      score: _scoreHistory.last,
    ));
  }

  void _onResetMatch(ResetMatchEvent event, Emitter<MatchState> emit) {
    _scoreHistory.clear();
    emit(const MatchInitial());
  }

  /// Whether undo is available.
  bool get canUndo => _scoreHistory.length > 1;
}
