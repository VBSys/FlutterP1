import 'package:flutter/widgets.dart';

import '../modules/home/home_page.dart';
import '../modules/splash/splash_page.dart';
import '../modules/login/login_page.dart';

// dependências
import '../modules/auth/services/auth_service.dart';
import '../modules/auth/repositories/auth_repository.dart';

class AppRoutes {
  // Nomes das rotas
  static const String home = '/';
  static const String splash = '/splash';
  static const String login = '/login';

  /// Gera as rotas com dependências resolvidas
  static Map<String, WidgetBuilder> getRoutes() {
    final authService = AuthService();
    final authRepository = AuthRepository();

    return {
      splash: (_) => SplashPage(authRepository: authRepository),
      login: (_) =>
          LoginPage(authService: authService, authRepository: authRepository),
      home: (_) => const HomePage(),
    };
  }
}
