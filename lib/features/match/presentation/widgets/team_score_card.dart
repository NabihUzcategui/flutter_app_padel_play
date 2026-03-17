import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/enums/padel_enums.dart';
import '../../domain/entities/match_score.dart';
import '../../domain/entities/team.dart';

/// Full-width team action button for scoring points.
class TeamScoreCard extends StatelessWidget {
  final Team team;
  final TeamSide side;
  final MatchScore score;
  final VoidCallback onScorePoint;

  const TeamScoreCard({
    super.key,
    required this.team,
    required this.side,
    required this.score,
    required this.onScorePoint,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final teamColor = side == TeamSide.team1
        ? AppTheme.team1Color(context)
        : AppTheme.team2Color(context);
    final isDark = theme.brightness == Brightness.dark;
    final isServing = score.servingTeam == side;
    final servingPlayer = score.servingPlayerIndex == 0
        ? team.player1.name
        : team.player2.name;

    return Material(
      color: teamColor.withValues(alpha: isDark ? 0.2 : 0.08),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onScorePoint,
        borderRadius: BorderRadius.circular(16),
        splashColor: teamColor.withValues(alpha: 0.2),
        highlightColor: teamColor.withValues(alpha: 0.1),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: teamColor.withValues(alpha: isDark ? 0.4 : 0.2),
            ),
          ),
          child: Row(
            children: [
              // ── Team info ─────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: teamColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          team.name,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: teamColor,
                          ),
                        ),
                        if (isServing) ...[
                          const SizedBox(width: 6),
                          Icon(
                            Icons.sports_tennis,
                            size: 14,
                            color: teamColor.withValues(alpha: 0.7),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${team.player1.name} · ${team.player2.name}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (isServing)
                      Text(
                        'Saca: $servingPlayer',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: teamColor.withValues(alpha: 0.7),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ),
              // ── Score button ──────────────────────────────────
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: teamColor,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: teamColor.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
