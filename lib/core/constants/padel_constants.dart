/// Constants for padel match rules.
class PadelConstants {
  PadelConstants._();

  /// Point sequence in a standard game: 0, 15, 30, 40.
  static const List<int> pointSequence = [0, 15, 30, 40];

  /// Number of games needed to win a set.
  static const int gamesForSet = 6;

  /// Number of sets needed to win the match (best of 3).
  static const int setsForMatch = 2;

  /// Minimum difference in games to win a set (except tie-break).
  static const int gamesDifference = 2;

  /// Games at which tie-break starts (both teams at this value).
  static const int tieBreakAt = 6;

  /// Points needed to win a tie-break.
  static const int tieBreakPoints = 7;

  /// Minimum point difference to win a tie-break.
  static const int tieBreakDifference = 2;

  /// Number of points after which service changes in tie-break.
  static const int tieBreakServiceChange = 2;
}
