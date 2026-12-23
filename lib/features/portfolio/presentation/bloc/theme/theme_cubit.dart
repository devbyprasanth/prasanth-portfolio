import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ThemeState extends Equatable {
  const ThemeState({this.themeMode = ThemeMode.dark});

  final ThemeMode themeMode;
  bool get isDarkMode => themeMode == ThemeMode.dark;

  @override
  List<Object?> get props => [themeMode];
}

/// Controls light/dark [ThemeMode] across the entire app.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({ThemeMode initialMode = ThemeMode.dark})
      : super(ThemeState(themeMode: initialMode));

  void toggleTheme() => emit(
        ThemeState(
          themeMode: state.isDarkMode ? ThemeMode.light : ThemeMode.dark,
        ),
      );
}
