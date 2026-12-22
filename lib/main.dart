import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'l10n/app_localizations.dart';
import 'providers/locale_provider.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/health_plan_screen.dart';
import 'screens/onboarding_screen.dart';
import 'theme.dart';
import 'providers/auth_provider.dart';
import 'providers/theme_provider.dart';


void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}


class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final themeMode = ref.watch(themeProvider);
    final locale = ref.watch(localeProvider);

    Widget getHomeWidget() {
      switch (authState.status) {
        case AuthStatus.unknown:
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        case AuthStatus.authenticated:
          final u = authState.userData;
          final onboarded = u?['onboarded'] == true;
          final w = u?['weight'] ?? 0;
          final weightNum = w is num ? w : 0;
          // Chỉ hiện onboarding cho tài khoản mới chưa có chỉ số cơ thể
          if (!onboarded && weightNum <= 0) {
            return const OnboardingScreen();
          }
          return MainScreen(userData: u);
        case AuthStatus.unauthenticated:
          return const LoginScreen();
      }
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Health Management & AI Assistant',
      themeMode: themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      // 🌐 Đa ngôn ngữ (Tiếng Việt / English)
      locale: locale,
      supportedLocales: kSupportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // 🧭 Màn hình mở đầu dựa trên trạng thái Auth
      home: getHomeWidget(),

      // 🔗 Định nghĩa route
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/main': (context) => const MainScreen(),
        '/health-plan': (context) => const HealthPlanScreen(),
      },
    );
  }
}
