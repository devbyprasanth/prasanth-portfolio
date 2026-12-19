import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'theme_state.dart';

/// Controls light/dark [ThemeMode] across the entire app.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({ThemeMode initialMode = ThemeMode.dark})
      : super(ThemeState(themeMode: initialMode));

  void toggleTheme() {
    emit(
      state.copyWith(
        themeMode: state.isDarkMode ? ThemeMode.light : ThemeMode.dark,
      ),
    );
  }
}
