import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';

void main() => runApp(const BeresinApp());

class BeresinApp extends StatelessWidget {
  const BeresinApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Beresin',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        locale: const Locale('id'),
        supportedLocales: const [Locale('id')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        builder: (_, child) => ColoredBox(
          color: appTheme.colorScheme.surface,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: child,
            ),
          ),
        ),
        // Auth gate: halaman mengikuti status login.
        home: ValueListenableBuilder<Akun?>(
          valueListenable: auth.akun,
          builder: (_, akun, __) =>
              akun == null ? const LoginPage() : const HomePage(),
        ),
      );
}
