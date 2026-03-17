import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/theme/app_theme.dart';
import 'app/theme/theme_cubit.dart';
import 'features/match/presentation/bloc/match_bloc.dart';
import 'features/match/presentation/pages/setup_page.dart';

void main() => runApp(const PadelPlayApp());

class PadelPlayApp extends StatelessWidget {
  const PadelPlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => MatchBloc()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'Padel Play',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            home: const SetupPage(),
          );
        },
      ),
    );
  }
}
