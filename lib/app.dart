import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'l10n/app_localizations.dart';

import 'flavors.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'core/router/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, AppThemeType>(
        builder: (context, themeType) {
          ThemeData activeTheme;
          final brightness = MediaQuery.platformBrightnessOf(context);

          // Calculate exactly which ThemeData to pass to the app
          switch (themeType) {
            case AppThemeType.light:
              activeTheme = AppTheme.lightTheme;
              break;
            case AppThemeType.dark:
              activeTheme = AppTheme.darkTheme;
              break;
            case AppThemeType.custom:
              activeTheme = AppTheme.customTheme;
              break;
            case AppThemeType.system:
              activeTheme = brightness == Brightness.dark
                  ? AppTheme.darkTheme
                  : AppTheme.lightTheme;
              break;
          }

          return MaterialApp.router(
            title: F.title,
            theme:
                activeTheme, // Force the app to use this exact calculated theme
            routerConfig: AppRouter.router,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'), // English
              Locale('ar'), // Arabic
              Locale('ml'), // Malayalam
            ],
            builder: (context, child) => _flavorBanner(
              child: child ?? const SizedBox(),
              show: kDebugMode,
            ),
          );
        },
      ),
    );
  }

  Widget _flavorBanner({required Widget child, bool show = true}) => show
      ? Banner(
          location: BannerLocation.topStart,
          message: F.name,
          color: Colors.green.withAlpha(150),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12.0,
            letterSpacing: 1.0,
          ),
          textDirection: TextDirection.ltr,
          child: child,
        )
      : Container(child: child);
}
