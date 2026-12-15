import 'package:flutter/material.dart';

import '../../features/auth/views/login_view.dart';
import '../../features/auth/views/signup_step1_view.dart';
import '../../features/profile/views/profile_view.dart';
import '../../features/shell/views/main_shell.dart';
import '../../features/shell/views/placeholder_view.dart';
import '../../features/trees/views/my_trees_view.dart';
import 'app_page_route.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings s) {
    switch (s.name) {
      case AppRoutes.login:
        return AppPageRoute(
          settings: s,
          kind: TransitionKind.fade,
          builder: (_) => const LoginView(),
        );
      case AppRoutes.signupStep1:
        return AppPageRoute(
          settings: s,
          builder: (_) => const SignupStep1View(),
        );
      case AppRoutes.shell:
        return AppPageRoute(
          settings: s,
          kind: TransitionKind.fade,
          builder: (_) => const MainShell(),
        );
      case AppRoutes.profile:
        return AppPageRoute(
          settings: s,
          kind: TransitionKind.slideLeft,
          builder: (_) => const ProfileView(),
        );
      case AppRoutes.myTrees:
        return AppPageRoute(settings: s, builder: (_) => const MyTreesView());
      default:
        return AppPageRoute(
          settings: s,
          builder: (_) => PlaceholderView(title: s.name ?? ''),
        );
    }
  }
}
