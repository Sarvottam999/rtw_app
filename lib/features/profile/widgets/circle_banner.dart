import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/pressable_scale.dart';

class CircleBanner extends StatelessWidget {
  const CircleBanner({super.key, required this.onJoin});
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF12303C), Color(0xFF0B1A22)],
        ),
        border: Border.all(color: AppColors.cyan.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyan.withValues(alpha: 0.28),
            blurRadius: 18,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cyan.withValues(alpha: 0.7)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 11,
                  color: AppColors.cyan,
                ),
                const SizedBox(width: 4),
                Text(
                  'MEMBERS ONLY',
                  style: AppText.roboto(
                    8,
                    weight: FontWeight.w500,
                    color: AppColors.cyan,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'The World Revival',
            style: AppText.roboto(20, weight: FontWeight.w700),
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Circle ',
                  style: AppText.roboto(
                    20,
                    weight: FontWeight.w700,
                    color: AppColors.cyan,
                  ),
                ),
                const WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Icon(
                    Icons.north_east_rounded,
                    size: 18,
                    color: AppColors.cyan,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Connect, compete and create\nmeaningful impact together.',
            style: AppText.roboto(11, color: const Color(0xFFB7C4CA)),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              PressableScale(
                onTap: onJoin,
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.cyan,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Join the Circle',
                        style: AppText.roboto(12, weight: FontWeight.w600),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward_rounded, size: 16),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              const _Perk(
                icon: Icons.workspace_premium_outlined,
                label: 'Exclusive\nbadges',
              ),
              const SizedBox(width: 14),
              const _Perk(icon: Icons.weekend_outlined, label: 'Free Roam'),
              const SizedBox(width: 14),
              const _Perk(
                icon: Icons.groups_outlined,
                label: 'Community\nevents',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Perk extends StatelessWidget {
  const _Perk({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Icon(icon, color: AppColors.cyan, size: 22),
      const SizedBox(height: 4),
      Text(
        label,
        textAlign: TextAlign.center,
        style: AppText.roboto(8, color: const Color(0xFFB7C4CA)),
      ),
    ],
  );
}
