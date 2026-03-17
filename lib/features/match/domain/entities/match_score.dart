import 'package:equatable/equatable.dart';

import '../../../../core/enums/padel_enums.dart';

/// Immutable snapshot of the current match score.
class MatchScore extends Equatable {
  /// Points in the current game for each team (index in pointSequence or raw for tie-break).
  final int team1Points;
  final int team2Points;

  /// Games won per set. Each list entry is a set, containing [team1Games, team2Games].
  final List<List<int>> gamesPerSet;

  /// Sets won by each team.
  final int team1Sets;
  final int team2Sets;

  /// Current set index (0-based).
  final int currentSetIndex;

  /// Whether the current game is in deuce state.
  final bool isDeuce;

  /// Which team has advantage (null if no advantage).
  final TeamSide? advantageTeam;

  /// Whether currently in a tie-break.
  final bool isTieBreak;

  /// Tie-break points (only used during tie-break).
  final int tieBreakTeam1;
  final int tieBreakTeam2;

  /// Index of the serving team (0 = team1, 1 = team2).
  final TeamSide servingTeam;

  /// Index of the serving player within their team (0 or 1).
  final int servingPlayerIndex;

  /// The current point type for display purposes.
  final PointType pointType;

  const MatchScore({
    this.team1Points = 0,
    this.team2Points = 0,
    this.gamesPerSet = const [
      [0, 0],
    ],
    this.team1Sets = 0,
    this.team2Sets = 0,
    this.currentSetIndex = 0,
    this.isDeuce = false,
    this.advantageTeam,
    this.isTieBreak = false,
    this.tieBreakTeam1 = 0,
    this.tieBreakTeam2 = 0,
    this.servingTeam = TeamSide.team1,
    this.servingPlayerIndex = 0,
    this.pointType = PointType.normal,
  });

  /// Creates a copy with modified fields.
  MatchScore copyWith({
    int? team1Points,
    int? team2Points,
    List<List<int>>? gamesPerSet,
    int? team1Sets,
    int? team2Sets,
    int? currentSetIndex,
    bool? isDeuce,
    TeamSide? advantageTeam,
    bool clearAdvantage = false,
    bool? isTieBreak,
    int? tieBreakTeam1,
    int? tieBreakTeam2,
    TeamSide? servingTeam,
    int? servingPlayerIndex,
    PointType? pointType,
  }) {
    return MatchScore(
      team1Points: team1Points ?? this.team1Points,
      team2Points: team2Points ?? this.team2Points,
      gamesPerSet: gamesPerSet ?? this.gamesPerSet,
      team1Sets: team1Sets ?? this.team1Sets,
      team2Sets: team2Sets ?? this.team2Sets,
      currentSetIndex: currentSetIndex ?? this.currentSetIndex,
      isDeuce: isDeuce ?? this.isDeuce,
      advantageTeam: clearAdvantage ? null : (advantageTeam ?? this.advantageTeam),
      isTieBreak: isTieBreak ?? this.isTieBreak,
      tieBreakTeam1: tieBreakTeam1 ?? this.tieBreakTeam1,
      tieBreakTeam2: tieBreakTeam2 ?? this.tieBreakTeam2,
      servingTeam: servingTeam ?? this.servingTeam,
      servingPlayerIndex: servingPlayerIndex ?? this.servingPlayerIndex,
      pointType: pointType ?? this.pointType,
    );
  }

  /// Display string for points in the current game.
  String displayPoints(TeamSide side) {
    if (isTieBreak) {
      return side == TeamSide.team1
          ? tieBreakTeam1.toString()
          : tieBreakTeam2.toString();
    }

    if (isDeuce) {
      if (advantageTeam == null) return 'D';
      if (advantageTeam == side) return 'AD';
      return '40';
    }

    const pointLabels = ['0', '15', '30', '40'];
    final idx = side == TeamSide.team1 ? team1Points : team2Points;
    return idx < pointLabels.length ? pointLabels[idx] : '40';
  }

  @override
  List<Object?> get props => [
        team1Points,
        team2Points,
        gamesPerSet,
        team1Sets,
        team2Sets,
        currentSetIndex,
        isDeuce,
        advantageTeam,
        isTieBreak,
        tieBreakTeam1,
        tieBreakTeam2,
        servingTeam,
        servingPlayerIndex,
        pointType,
      ];
}
