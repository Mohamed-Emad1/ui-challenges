import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_challenge/features/home/presentation/manager/cubit/darkmode_cubit.dart';
import 'package:ui_challenge/features/home/presentation/views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DarkModeCubit(),
      child: BlocBuilder<DarkModeCubit, DarkModeState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Responsive Layout Demo',
            themeMode: _getThemeMode(state),
            darkTheme: ThemeData.dark(useMaterial3: true),
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            home: const HomeView(),
          );
        },
      ),
    );
  }
  
  ThemeMode _getThemeMode(DarkModeState state) {
    if (state is DarkModeEnabled) {
      return ThemeMode.dark;
    } else if (state is DarkModeDisabled) {
      return ThemeMode.light;
    }
    return ThemeMode.system; // Default to system theme
  }
}
