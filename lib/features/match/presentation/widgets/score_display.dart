import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/enums/padel_enums.dart';
import '../../domain/entities/match_score.dart';
import '../../domain/entities/team.dart';

/// Premium scoreboard widget with large prominent points and clean sets display.
class ScoreDisplay extends StatelessWidget {
  final MatchScore score;
  final Team team1;
  final Team team2;

  const ScoreDisplay({
    super.key,
    required this.score,
    required this.team1,
    required this.team2,
  });

  @override
  Widget build(BuildContext context) {
    final t1Color = AppTheme.team1Color(context);
    final t2Color = AppTheme.team2Color(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Sets summary row ──────────────────────────────────
        _buildSetsRow(context, t1Color, t2Color),
        const SizedBox(height: 16),

        // ── Main points display ───────────────────────────────
        _buildMainPoints(context, t1Color, t2Color),
        const SizedBox(height: 12),

        // ── Point type indicator ──────────────────────────────
        _buildPointTypeChip(context),
        const SizedBox(height: 12),

        // ── Games in current set ─────────────────────────────
        _buildCurrentSetGames(context, t1Color, t2Color),
      ],
    );
  }

  Widget _buildSetsRow(BuildContext context, Color t1Color, Color t2Color) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Team 1 sets
        _buildSetsBadge(context, team1.name, score.team1Sets, t1Color),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'SETS',
            style: theme.textTheme.labelSmall?.copyWith(
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
            ),
          ),
        ),
        // Team 2 sets
        _buildSetsBadge(context, team2.name, score.team2Sets, t2Color),
      ],
    );
  }

  Widget _buildSetsBadge(
      BuildContext context, String label, int sets, Color color) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$sets',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainPoints(BuildContext context, Color t1Color, Color t2Color) {
    final theme = Theme.of(context);
    final t1Display = score.displayPoints(TeamSide.team1);
    final t2Display = score.displayPoints(TeamSide.team2);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Team 1 point
        Expanded(
          child: _buildTeamPointBox(context, t1Display, team1.name, t1Color),
        ),
        // Separator
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            ':',
            style: theme.textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.w300,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.25),
            ),
          ),
        ),
        // Team 2 point
        Expanded(
          child: _buildTeamPointBox(context, t2Display, team2.name, t2Color),
        ),
      ],
    );
  }

  Widget _buildTeamPointBox(
      BuildContext context, String points, String teamName, Color color) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.15 : 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Text(
            teamName,
            style: theme.textTheme.labelSmall?.copyWith(
              color: color.withValues(alpha: 0.8),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: child,
            ),
            child: Text(
              points,
              key: ValueKey('$teamName-$points'),
              style: theme.textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.w900,
                fontSize: 72,
                height: 1,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPointTypeChip(BuildContext context) {
    final theme = Theme.of(context);
    final label = _pointTypeLabel();
    final isSpecial =
        score.pointType == PointType.deuce ||
        score.pointType == PointType.advantage ||
        score.isTieBreak;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isSpecial
            ? theme.colorScheme.primary.withValues(alpha: 0.1)
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
        border: isSpecial
            ? Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3))
            : null,
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
          color: isSpecial
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  Widget _buildCurrentSetGames(
      BuildContext context, Color t1Color, Color t2Color) {
    final theme = Theme.of(context);
    final currentSet = score.gamesPerSet[score.currentSetIndex];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Games:',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: t1Color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '${currentSet[0]}',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: t1Color,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            '-',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: t2Color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '${currentSet[1]}',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: t2Color,
            ),
          ),
        ),
        // Show previous sets if any
        if (score.currentSetIndex > 0) ...[
          const SizedBox(width: 12),
          ...List.generate(score.currentSetIndex, (i) {
            return Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                '(${score.gamesPerSet[i][0]}-${score.gamesPerSet[i][1]})',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }),
        ],
      ],
    );
  }

  String _pointTypeLabel() {
    if (score.isTieBreak) return 'TIE-BREAK';
    switch (score.pointType) {
      case PointType.deuce:
        return 'DEUCE';
      case PointType.advantage:
        return 'VENTAJA';
      case PointType.tiebreak:
        return 'TIE-BREAK';
      case PointType.normal:
        return 'GAME';
    }
  }
}
