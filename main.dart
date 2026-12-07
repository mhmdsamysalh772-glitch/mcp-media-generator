import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'models/app_state.dart';
import 'screens/dashboard_screen.dart';
import 'screens/welcome_login_screens.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ZaraiLiAyZolApp());
}

class ZaraiLiAyZolApp extends StatefulWidget {
  const ZaraiLiAyZolApp({super.key});

  @override
  State<ZaraiLiAyZolApp> createState() => _ZaraiLiAyZolAppState();
}

class _ZaraiLiAyZolAppState extends State<ZaraiLiAyZolApp> {
  final AppState _state = AppState();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _state,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'زراعي لي أي زول',
          theme: AppTheme.buildTheme(),
          locale: Locale(_state.lang),
          supportedLocales: const [Locale('ar'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: _state.loggedIn ? DashboardScreen(state: _state) : WelcomeScreen(state: _state),
        );
      },
    );
  }
}
