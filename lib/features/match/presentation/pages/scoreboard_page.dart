import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../app/theme/theme_cubit.dart';
import '../../../../core/enums/padel_enums.dart';
import '../bloc/match_bloc.dart';
import '../bloc/match_event.dart';
import '../bloc/match_state.dart';
import '../widgets/score_display.dart';
import '../widgets/team_score_card.dart';

/// Real-time scoreboard page for an active match.
class ScoreboardPage extends StatelessWidget {
  const ScoreboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MatchBloc, MatchState>(
      listener: (context, state) {
        if (state is MatchFinished) {
          _showWinnerDialog(context, state);
        }
      },
      builder: (context, state) {
        if (state is MatchInProgress) {
          return _buildScoreboard(context, state);
        }
        if (state is MatchFinished) {
          return _buildFinishedScoreboard(context, state);
        }
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildScoreboard(BuildContext context, MatchInProgress state) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Marcador'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => _showExitDialog(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              context.watch<ThemeCubit>().isDark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
            tooltip: 'Cambiar tema',
          ),
          IconButton(
            icon: const Icon(Icons.undo),
            onPressed: context.read<MatchBloc>().canUndo
                ? () =>
                    context.read<MatchBloc>().add(const UndoLastPointEvent())
                : null,
            tooltip: 'Deshacer último punto',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              // ── Score display (takes remaining space) ─────────
              Expanded(
                child: Center(
                  child: ScoreDisplay(
                    score: state.score,
                    team1: state.team1,
                    team2: state.team2,
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // ── Team action cards (stacked) ────────────────────
              TeamScoreCard(
                team: state.team1,
                side: TeamSide.team1,
                score: state.score,
                onScorePoint: () => context
                    .read<MatchBloc>()
                    .add(const ScorePointEvent(team: TeamSide.team1)),
              ),
              const SizedBox(height: 8),
              TeamScoreCard(
                team: state.team2,
                side: TeamSide.team2,
                score: state.score,
                onScorePoint: () => context
                    .read<MatchBloc>()
                    .add(const ScorePointEvent(team: TeamSide.team2)),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFinishedScoreboard(BuildContext context, MatchFinished state) {
    final theme = Theme.of(context);
    final winnerColor = state.winner == TeamSide.team1
        ? AppTheme.team1Color(context)
        : AppTheme.team2Color(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Partido Finalizado'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emoji_events, size: 80, color: winnerColor),
              const SizedBox(height: 16),
              Text(
                '¡${state.winningTeam.name} gana!',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: winnerColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${state.winningTeam.player1.name} & ${state.winningTeam.player2.name}',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 32),
              ScoreDisplay(
                score: state.finalScore,
                team1: state.team1,
                team2: state.team2,
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        context.read<MatchBloc>().add(const UndoLastPointEvent());
                      },
                      icon: const Icon(Icons.undo),
                      label: const Text('Deshacer'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.read<MatchBloc>().add(const ResetMatchEvent());
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.replay),
                      label: const Text('Nuevo Partido'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }



  void _showWinnerDialog(BuildContext context, MatchFinished state) {
    final winnerColor = state.winner == TeamSide.team1
        ? AppTheme.team1Color(context)
        : AppTheme.team2Color(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            Icon(Icons.emoji_events, size: 56, color: winnerColor),
            const SizedBox(height: 12),
            const Text('¡Partido Finalizado!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${state.winningTeam.name} gana',
              style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: winnerColor,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              '${state.winningTeam.player1.name} & ${state.winningTeam.player2.name}',
              style: Theme.of(ctx).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Sets: ${state.finalScore.team1Sets} - ${state.finalScore.team2Sets}',
              style: Theme.of(ctx).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Ver marcador'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<MatchBloc>().add(const ResetMatchEvent());
              Navigator.of(context).pop();
            },
            child: const Text('Nuevo Partido'),
          ),
        ],
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Abandonar partido?'),
        content: const Text(
          'Se perderá el progreso del partido actual.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<MatchBloc>().add(const ResetMatchEvent());
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Abandonar'),
          ),
        ],
      ),
    );
  }
}
