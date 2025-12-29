import 'package:boby_ai_movie_app/core/dependency/di.dart';
import 'package:boby_ai_movie_app/core/routing/router.dart';
import 'package:boby_ai_movie_app/core/utils/app_theme.dart';
import 'package:boby_ai_movie_app/translations/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppInit extends StatefulWidget {
  const AppInit({super.key});

  @override
  State<AppInit> createState() => _AppInitState();
}

class _AppInitState extends State<AppInit> {
  final _appRouter = getIt<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: t.common.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme(Brightness.light, context),
      darkTheme: AppTheme.theme(Brightness.dark, context),
      routeInformationParser: _appRouter.defaultRouteParser(),
      routerDelegate: _appRouter.delegate(),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocaleUtils.supportedLocales,
    );
  }
}
