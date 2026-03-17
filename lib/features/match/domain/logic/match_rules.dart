import '../../../../core/constants/padel_constants.dart';
import '../../../../core/enums/padel_enums.dart';
import '../entities/match_score.dart';

/// Pure logic for padel match scoring — no Flutter dependencies.
class MatchRules {
  const MatchRules._();

  /// Scores a point for the given [team] and returns the updated [MatchScore].
  static MatchScore scorePoint(MatchScore score, TeamSide team) {
    if (score.isTieBreak) {
      return _scoreTieBreakPoint(score, team);
    }
    return _scoreNormalPoint(score, team);
  }

  // ─── Normal game scoring ───────────────────────────────────────────

  static MatchScore _scoreNormalPoint(MatchScore score, TeamSide team) {
    // Handle deuce scenarios
    if (score.isDeuce) {
      return _scoreDeucePoint(score, team);
    }

    final scoringPoints =
        team == TeamSide.team1 ? score.team1Points : score.team2Points;
    final otherPoints =
        team == TeamSide.team1 ? score.team2Points : score.team1Points;

    // Check if this point wins the game
    if (scoringPoints >= 3) {
      // Both at 40 → enter deuce
      if (otherPoints >= 3) {
        return score.copyWith(
          isDeuce: true,
          clearAdvantage: true,
          pointType: PointType.deuce,
        );
      }
      // Scoring team wins the game
      return _winGame(score, team);
    }

    // Normal point increment
    if (team == TeamSide.team1) {
      final newPoints = score.team1Points + 1;
      // Check if entering deuce
      if (newPoints >= 3 && score.team2Points >= 3) {
        return score.copyWith(
          team1Points: newPoints,
          isDeuce: true,
          clearAdvantage: true,
          pointType: PointType.deuce,
        );
      }
      return score.copyWith(team1Points: newPoints);
    } else {
      final newPoints = score.team2Points + 1;
      if (newPoints >= 3 && score.team1Points >= 3) {
        return score.copyWith(
          team2Points: newPoints,
          isDeuce: true,
          clearAdvantage: true,
          pointType: PointType.deuce,
        );
      }
      return score.copyWith(team2Points: newPoints);
    }
  }

  static MatchScore _scoreDeucePoint(MatchScore score, TeamSide team) {
    if (score.advantageTeam == null) {
      // No advantage yet → give advantage to scoring team
      return score.copyWith(
        advantageTeam: team,
        pointType: PointType.advantage,
      );
    }

    if (score.advantageTeam == team) {
      // Scoring team has advantage → wins the game
      return _winGame(score, team);
    }

    // Other team had advantage → back to deuce
    return score.copyWith(
      isDeuce: true,
      clearAdvantage: true,
      pointType: PointType.deuce,
    );
  }

  // ─── Tie-break scoring ─────────────────────────────────────────────

  static MatchScore _scoreTieBreakPoint(MatchScore score, TeamSide team) {
    final newT1 =
        team == TeamSide.team1 ? score.tieBreakTeam1 + 1 : score.tieBreakTeam1;
    final newT2 =
        team == TeamSide.team2 ? score.tieBreakTeam2 + 1 : score.tieBreakTeam2;

    final scoringPts = team == TeamSide.team1 ? newT1 : newT2;
    final otherPts = team == TeamSide.team1 ? newT2 : newT1;

    // Check if tie-break is won
    if (scoringPts >= PadelConstants.tieBreakPoints &&
        (scoringPts - otherPts) >= PadelConstants.tieBreakDifference) {
      // Win the set via tie-break
      return _winSet(
        score.copyWith(
          tieBreakTeam1: newT1,
          tieBreakTeam2: newT2,
        ),
        team,
      );
    }

    // Rotate service in tie-break
    final totalPoints = newT1 + newT2;
    var newScore = score.copyWith(
      tieBreakTeam1: newT1,
      tieBreakTeam2: newT2,
      pointType: PointType.tiebreak,
    );

    // First point is served by the team that was serving, then every 2 points
    if (totalPoints > 0 &&
        totalPoints % PadelConstants.tieBreakServiceChange == 0) {
      newScore = _rotateService(newScore);
    }

    return newScore;
  }

  // ─── Win game / set / match ────────────────────────────────────────

  static MatchScore _winGame(MatchScore score, TeamSide team) {
    final setIdx = score.currentSetIndex;
    final updatedGames =
        score.gamesPerSet.map((s) => List<int>.from(s)).toList();
    final teamIdx = team == TeamSide.team1 ? 0 : 1;

    updatedGames[setIdx][teamIdx]++;

    final t1Games = updatedGames[setIdx][0];
    final t2Games = updatedGames[setIdx][1];

    // Check if set is won
    final scoringGames = team == TeamSide.team1 ? t1Games : t2Games;
    final otherGames = team == TeamSide.team1 ? t2Games : t1Games;

    var newScore = score.copyWith(
      team1Points: 0,
      team2Points: 0,
      gamesPerSet: updatedGames,
      isDeuce: false,
      clearAdvantage: true,
      pointType: PointType.normal,
    );

    // Rotate service after each game
    newScore = _rotateService(newScore);

    if (scoringGames >= PadelConstants.gamesForSet &&
        (scoringGames - otherGames) >= PadelConstants.gamesDifference) {
      return _winSet(newScore, team);
    }

    // Check for tie-break
    if (t1Games == PadelConstants.tieBreakAt &&
        t2Games == PadelConstants.tieBreakAt) {
      return newScore.copyWith(
        isTieBreak: true,
        tieBreakTeam1: 0,
        tieBreakTeam2: 0,
        pointType: PointType.tiebreak,
      );
    }

    return newScore;
  }

  static MatchScore _winSet(MatchScore score, TeamSide team) {
    final newT1Sets =
        team == TeamSide.team1 ? score.team1Sets + 1 : score.team1Sets;
    final newT2Sets =
        team == TeamSide.team2 ? score.team2Sets + 1 : score.team2Sets;

    final winningSets = team == TeamSide.team1 ? newT1Sets : newT2Sets;

    // Check if match is won
    if (winningSets >= PadelConstants.setsForMatch) {
      return score.copyWith(
        team1Sets: newT1Sets,
        team2Sets: newT2Sets,
        team1Points: 0,
        team2Points: 0,
        isDeuce: false,
        clearAdvantage: true,
        isTieBreak: false,
        tieBreakTeam1: 0,
        tieBreakTeam2: 0,
        pointType: PointType.normal,
      );
    }

    // Start new set
    final updatedGames =
        score.gamesPerSet.map((s) => List<int>.from(s)).toList();
    updatedGames.add([0, 0]);

    return score.copyWith(
      team1Sets: newT1Sets,
      team2Sets: newT2Sets,
      team1Points: 0,
      team2Points: 0,
      gamesPerSet: updatedGames,
      currentSetIndex: score.currentSetIndex + 1,
      isDeuce: false,
      clearAdvantage: true,
      isTieBreak: false,
      tieBreakTeam1: 0,
      tieBreakTeam2: 0,
      pointType: PointType.normal,
    );
  }

  // ─── Service rotation ──────────────────────────────────────────────

  static MatchScore _rotateService(MatchScore score) {
    // The service order rotates: T1P1 → T2P1 → T1P2 → T2P2 → repeat
    final currentTeam = score.servingTeam;
    final currentPlayer = score.servingPlayerIndex;

    TeamSide nextTeam;
    int nextPlayer;

    if (currentTeam == TeamSide.team1) {
      nextTeam = TeamSide.team2;
      nextPlayer = currentPlayer; // same player index on other team
    } else {
      nextTeam = TeamSide.team1;
      // After both teams have served with same player index, move to next player
      nextPlayer = (currentPlayer + 1) % 2;
    }

    return score.copyWith(
      servingTeam: nextTeam,
      servingPlayerIndex: nextPlayer,
    );
  }

  /// Checks if the match has been won.
  static bool isMatchWon(MatchScore score) {
    return score.team1Sets >= PadelConstants.setsForMatch ||
        score.team2Sets >= PadelConstants.setsForMatch;
  }

  /// Returns the winning team side, or null if match is not over.
  static TeamSide? getWinner(MatchScore score) {
    if (score.team1Sets >= PadelConstants.setsForMatch) return TeamSide.team1;
    if (score.team2Sets >= PadelConstants.setsForMatch) return TeamSide.team2;
    return null;
  }
}
