import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/pressable_scale.dart';

/// Placeholder landing tab (no design supplied) with the profile entry point.
class HomeView extends StatelessWidget {
  const HomeView({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Row(
              children: [
                PressableScale(
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.profile),
                  child: Container(
                    width: 40,
                    height: 40,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.green, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.asset(AppAssets.avatar, fit: BoxFit.cover),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(title, style: AppText.inter(20, weight: FontWeight.w600)),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Coming soon',
                style: AppText.inter(14, color: AppColors.textMuted),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
