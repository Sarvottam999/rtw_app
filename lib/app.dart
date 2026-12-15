import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routes/app_router.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/profile/providers/profile_provider.dart';
import 'features/shell/providers/nav_provider.dart';
import 'features/trees/providers/trees_provider.dart';

class RtwApp extends StatelessWidget {
  const RtwApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => TreesProvider()),
      ],
      child: MaterialApp(
        title: 'RTW',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        // Keep typography identical to the design regardless of the
        // device's font-size setting.
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.0,
          child: child!,
        ),
        initialRoute: AppRoutes.login,
        onGenerateInitialRoutes: (name) => [
          AppRouter.onGenerateRoute(const RouteSettings(name: AppRoutes.login)),
        ],
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
