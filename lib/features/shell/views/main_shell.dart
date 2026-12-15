import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../trees/views/my_trees_view.dart';
import '../providers/nav_provider.dart';
import '../widgets/app_bottom_nav.dart';
import 'home_view.dart';

/// Hosts the bottom navigation; tabs are kept alive and cross-fade.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavProvider>();
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: IndexedStack(
        index: nav.index,
        children: [
          const HomeView(title: 'Home'),
          const HomeView(title: 'Challenges'),
          MyTreesView(standalone: false, onBack: () => nav.select(0)),
          const HomeView(title: 'Rewards'),
          const HomeView(title: 'Store'),
        ],
      ),
      bottomNavigationBar: AppBottomNav(index: nav.index, onTap: nav.select),
    );
  }
}
