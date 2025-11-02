// lib/core/app/theme/theme_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState(themeMode: ThemeMode.system));

  // Método público para cambiar el tema
  void setTheme(ThemeMode themeMode) {
    emit(state.copyWith(themeMode: themeMode));
  }

  void toggleTheme() {
    final bool isDark = state.themeMode == ThemeMode.dark;
    emit(state.copyWith(
      themeMode: isDark ? ThemeMode.light : ThemeMode.dark,
    ));
  }
}