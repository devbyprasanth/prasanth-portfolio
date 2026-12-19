import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

class ThemeState extends Equatable {
  const ThemeState({this.themeMode = ThemeMode.dark});

  final ThemeMode themeMode;

  bool get isDarkMode => themeMode == ThemeMode.dark;

  ThemeState copyWith({ThemeMode? themeMode}) {
    return ThemeState(themeMode: themeMode ?? this.themeMode);
  }

  @override
  List<Object?> get props => [themeMode];
}
