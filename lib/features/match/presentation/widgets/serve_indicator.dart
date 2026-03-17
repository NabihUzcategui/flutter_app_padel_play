import 'package:flutter/material.dart';

import '../../../../core/enums/padel_enums.dart';
import '../../domain/entities/match_score.dart';

/// Reusable widget to indicate which player is currently serving.
class ServeIndicator extends StatelessWidget {
  final MatchScore score;
  final TeamSide teamSide;

  const ServeIndicator({
    super.key,
    required this.score,
    required this.teamSide,
  });

  @override
  Widget build(BuildContext context) {
    final isServing = score.servingTeam == teamSide;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: isServing ? 1.0 : 0.0,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.sports_tennis,
          size: 16,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
