import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/theme_cubit.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/enums/padel_enums.dart';
import '../../domain/entities/player.dart';
import '../../domain/entities/team.dart';
import '../bloc/match_bloc.dart';
import '../bloc/match_event.dart';
import 'scoreboard_page.dart';

/// Page where players enter their names and are assigned to teams.
class SetupPage
    extends
        StatefulWidget {
  const SetupPage({
    super.key,
  });

  @override
  State<
    SetupPage
  >
  createState() => _SetupPageState();
}

class _SetupPageState
    extends
        State<
          SetupPage
        > {
  final _formKey =
      GlobalKey<
        FormState
      >();
  final _player1Controller = TextEditingController();
  final _player2Controller = TextEditingController();
  final _player3Controller = TextEditingController();
  final _player4Controller = TextEditingController();

  TeamSide _initialServer = TeamSide.team1;

  @override
  void dispose() {
    _player1Controller.dispose();
    _player2Controller.dispose();
    _player3Controller.dispose();
    _player4Controller.dispose();
    super.dispose();
  }

  void _startMatch() {
    if (!_formKey.currentState!.validate()) return;

    final team1 = Team(
      name: 'Equipo 1',
      player1: Player(
        id: '1',
        name: _player1Controller.text.trim(),
      ),
      player2: Player(
        id: '2',
        name: _player2Controller.text.trim(),
      ),
    );

    final team2 = Team(
      name: 'Equipo 2',
      player1: Player(
        id: '3',
        name: _player3Controller.text.trim(),
      ),
      player2: Player(
        id: '4',
        name: _player4Controller.text.trim(),
      ),
    );

    context
        .read<
          MatchBloc
        >()
        .add(
          SetupMatchEvent(
            team1: team1,
            team2: team2,
            initialServer: _initialServer,
          ),
        );

    Navigator.of(
      context,
    ).push(
      MaterialPageRoute(
        builder:
            (
              _,
            ) => const ScoreboardPage(),
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final theme = Theme.of(
      context,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Padel Play',
        ),
        actions: [
          IconButton(
            icon: Icon(
              context
                      .watch<
                        ThemeCubit
                      >()
                      .isDark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            onPressed: () => context
                .read<
                  ThemeCubit
                >()
                .toggleTheme(),
            tooltip: 'Cambiar tema',
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ── Scrollable form content ───────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    12,
                    16,
                    8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ── App header (compact) ──────────────────
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.sports_tennis,
                            size: 28,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Nuevo Partido',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 30,
                      ),

                      // ── Team 1 ────────────────────────────────
                      _buildTeamSection(
                        context,
                        title: 'Equipo 1',
                        color: AppColors.team1,
                        player1Controller: _player1Controller,
                        player2Controller: _player2Controller,
                        player1Hint: 'Jugador 1',
                        player2Hint: 'Jugador 2',
                      ),
                      const SizedBox(
                        height: 30,
                      ),

                      // ── VS divider ────────────────────────────
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: theme.colorScheme.outline.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            child: Text(
                              'VS',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2,
                                color: theme.colorScheme.onSurface.withValues(
                                  alpha: 0.6,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: theme.colorScheme.outline.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 30,
                      ),

                      // ── Team 2 ────────────────────────────────
                      _buildTeamSection(
                        context,
                        title: 'Equipo 2',
                        color: AppColors.team2,
                        player1Controller: _player3Controller,
                        player2Controller: _player4Controller,
                        player1Hint: 'Jugador 3',
                        player2Hint: 'Jugador 4',
                      ),
                      const SizedBox(
                        height: 34,
                      ),

                      // ── Server picker (compact, inline) ───────
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.sports_tennis,
                                size: 22,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Text(
                                'Saca:',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(
                                width: 12,
                              ),
                              Expanded(
                                child: _buildServerOption(
                                  context,
                                  'Equipo 1',
                                  TeamSide.team1,
                                  AppColors.team1,
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                child: _buildServerOption(
                                  context,
                                  'Equipo 2',
                                  TeamSide.team2,
                                  AppColors.team2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Fixed bottom button ───────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  8,
                  16,
                  16,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _startMatch,
                    child: const Text(
                      'Comenzar Partido',
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamSection(
    BuildContext context, {
    required String title,
    required Color color,
    required TextEditingController player1Controller,
    required TextEditingController player2Controller,
    required String player1Hint,
    required String player2Hint,
  }) {
    final theme = Theme.of(
      context,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(
          12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            TextFormField(
              controller: player1Controller,
              decoration: InputDecoration(
                hintText: player1Hint,
                prefixIcon: const Icon(
                  Icons.person_outline,
                  size: 20,
                ),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              textCapitalization: TextCapitalization.words,
              validator:
                  (
                    v,
                  ) =>
                      (v ==
                              null ||
                          v.trim().isEmpty)
                      ? 'Ingresa un nombre'
                      : null,
            ),
            const SizedBox(
              height: 8,
            ),
            TextFormField(
              controller: player2Controller,
              decoration: InputDecoration(
                hintText: player2Hint,
                prefixIcon: const Icon(
                  Icons.person_outline,
                  size: 20,
                ),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
              textCapitalization: TextCapitalization.words,
              validator:
                  (
                    v,
                  ) =>
                      (v ==
                              null ||
                          v.trim().isEmpty)
                      ? 'Ingresa un nombre'
                      : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServerOption(
    BuildContext context,
    String label,
    TeamSide side,
    Color color,
  ) {
    final isSelected =
        _initialServer ==
        side;
    final theme = Theme.of(
      context,
    );

    return GestureDetector(
      onTap: () => setState(
        () => _initialServer = side,
      ),
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 200,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(
                  alpha: 0.1,
                )
              : Colors.transparent,
          borderRadius: BorderRadius.circular(
            10,
          ),
          border: Border.all(
            color: isSelected
                ? color
                : theme.colorScheme.outline.withValues(
                    alpha: 0.3,
                  ),
            width: isSelected
                ? 2
                : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: isSelected
                  ? FontWeight.w700
                  : FontWeight.normal,
              color: isSelected
                  ? color
                  : theme.colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
