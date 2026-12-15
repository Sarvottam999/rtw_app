import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_dimens.dart';
import '../../../core/routes/app_page_route.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../shell/views/placeholder_view.dart';
import '../providers/profile_provider.dart';
import '../widgets/circle_banner.dart';
import '../widgets/menu_tiles.dart';
import '../widgets/profile_header.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  void _open(BuildContext c, String title) =>
      Navigator.of(c)
          .push(AppPageRoute(builder: (_) => PlaceholderView(title: title)));

  @override
  Widget build(BuildContext context) {
    final user = context.watch<ProfileProvider>().user;

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppDimens.pagePadding,
                  12,
                  AppDimens.pagePadding,
                  16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: CircleIconButton(
                        icon: Icons.close_rounded,
                        size: 30,
                        iconSize: 20,
                        background: Colors.transparent,
                        borderColor: Colors.transparent,
                        iconColor: const Color(0xFFD0D2D5),
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                    ),
                    ProfileHeader(user: user),
                    const SizedBox(height: 18),
                    CircleBanner(
                      onJoin: () => _open(context, 'World Revival Circle'),
                    ),
                    const SizedBox(height: 16),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: MenuCard(
                              icon: Icons.bar_chart_rounded,
                              title: 'My Impact',
                              subtitle:
                                  'Track and grow your\nreal-world impact.',
                              onTap: () => _open(context, 'My Impact'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: MenuCard(
                              icon: Icons.groups_rounded,
                              title: 'Friends',
                              subtitle: 'Connect and engage\nwith your friends',
                              onTap: () => _open(context, 'Friends'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: MenuCard(
                              icon: Icons.park_rounded,
                              title: 'My Trees',
                              subtitle: "See what's growing.",
                              onTap: () =>
                                  Navigator.of(context)
                                      .pushNamed(AppRoutes.myTrees),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: MenuCard(
                              icon: Icons.emoji_events_outlined,
                              title: 'Leaderboard',
                              subtitle: 'Manage and explore\nglobal rankings.',
                              onTap: () => _open(context, 'Leaderboard'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 10),
                      child: Text(
                        'ACCOUNT',
                        style: AppText.roboto(
                          10,
                          weight: FontWeight.w500,
                          color: AppColors.textMuted,
                          letterSpacing: 1.6,
                        ),
                      ),
                    ),
                    MenuRow(
                      icon: Icons.headset_mic_outlined,
                      title: 'Help & Support',
                      onTap: () => _open(context, 'Help & Support'),
                    ),
                    const SizedBox(height: 8),
                    MenuRow(
                      icon: Icons.settings_rounded,
                      title: 'Settings & Privacy',
                      onTap: () => _open(context, 'Settings & Privacy'),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.pagePadding,
                0,
                AppDimens.pagePadding,
                20,
              ),
              child: PressableScale(
                onTap: () =>
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil(AppRoutes.login, (_) => false),
                child: Container(
                  height: 54,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1114),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.red.withValues(alpha: 0.8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.logout_rounded,
                        color: AppColors.red,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Log out',
                        style: AppText.roboto(
                          16,
                          weight: FontWeight.w500,
                          color: AppColors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
