import 'package:hydrated_bloc/hydrated_bloc.dart';

/// Defines the available themes in the application, supporting infinite custom themes
/// beyond the standard light/dark modes.
enum AppThemeType { system, light, dark, custom }

/// Manages the application's [AppThemeType] (System, Light, Dark, Custom).
/// Uses [HydratedCubit] to automatically persist the user's choice to local disk.
class ThemeCubit extends HydratedCubit<AppThemeType> {
  // Fresh installs default to AppThemeType.system, letting the OS dictate the colors.
  ThemeCubit() : super(AppThemeType.system);

  /// Changes the theme and automatically saves the new preference to disk.
  void updateTheme(AppThemeType themeType) => emit(themeType);

  @override
  AppThemeType fromJson(Map<String, dynamic> json) {
    // Safely reads the saved enum index from disk on startup
    final int? themeIndex = json['theme_type'] as int?;
    if (themeIndex != null &&
        themeIndex >= 0 &&
        themeIndex < AppThemeType.values.length) {
      return AppThemeType.values[themeIndex];
    }
    return AppThemeType.system; // Fallback
  }

  @override
  Map<String, dynamic> toJson(AppThemeType state) {
    // Saves the enum index to disk every time the state changes
    return {'theme_type': state.index};
  }
}
