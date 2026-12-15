import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../providers/profile_provider.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.user});
  final UserProfile user;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 76,
          height: 76,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.green, width: 2.5),
          ),
          child: ClipOval(
            child: Image.asset(AppAssets.avatar, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.name,
                style: AppText.roboto(22, weight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF16352A),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.green),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.eco,
                      color: AppColors.limeBright,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${user.impactPoints} IP',
                      style: AppText.roboto(11, weight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Column(
          children: [
            SizedBox(
              width: 56,
              height: 56,
              child: Image.asset(AppAssets.badge, fit: BoxFit.contain),
            ),
            const SizedBox(height: 2),
            Text(
              user.badgeTitle,
              style: AppText.roboto(10, color: AppColors.textMuted),
            ),
          ],
        ),
      ],
    );
  }
}
