import 'package:connect_b/features/auth/presentation/pages/login_page.dart';
import 'package:connect_b/features/auth/presentation/pages/signup_page.dart';
import 'package:connect_b/features/profile/presentation/pages/profile_edit_page.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  const AppRoutes._();

  static const String login = '/login';
  static const String signUp = '/signup';
  static const String home = '/home';
  static const String profileEdit = '/profile/edit';
}

class AppRouter {
  const AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute<void>(
          builder: (_) => const LoginPage(),
          settings: settings,
        );
      case AppRoutes.signUp:
        return MaterialPageRoute<void>(
          builder: (_) => const SignUpPage(),
          settings: settings,
        );
      case AppRoutes.home:
        return MaterialPageRoute<void>(
          builder: (_) => const _HomePlaceholder(),
          settings: settings,
        );
      case AppRoutes.profileEdit:
        return MaterialPageRoute<bool?>(
          builder: (_) => const ProfileEditPage(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const _UnknownRoutePage(),
          settings: settings,
        );
    }
  }
}

class _HomePlaceholder extends StatelessWidget {
  const _HomePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BAUST Connect')),
      body: const Center(child: Text('Dashboard coming soon')),
    );
  }
}

class _UnknownRoutePage extends StatelessWidget {
  const _UnknownRoutePage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Route not found')));
  }
}
