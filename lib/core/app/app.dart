import 'package:brain_forge/core/gen/translations.g.dart';
import 'package:brain_forge/core/injection/injection.dart';
import 'package:brain_forge/core/router/app_router.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return TranslationProvider(
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            title: 'Brain Forge',
            routerConfig: inject<AppRouter>().config(),
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            locale: TranslationProvider.of(context).flutterLocale,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
              child: child!,
            ),
            supportedLocales: AppLocaleUtils.supportedLocales,
          );
        },
      ),
    );
  }
}
