import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'pressable_scale.dart';

/// Circular back / close button used in every header.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 38,
    this.background = const Color(0xFF2B2F2D),
    this.iconColor = AppColors.textPrimary,
    this.iconSize = 20,
    this.borderColor = const Color(0x33FFFFFF),
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color background;
  final Color iconColor;
  final double iconSize;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.92,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: background,
          border: Border.all(color: borderColor),
        ),
        child: Icon(icon, color: iconColor, size: iconSize),
      ),
    );
  }
}

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.size = 38, this.onTap});
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => CircleIconButton(
    icon: Icons.chevron_left_rounded,
    size: size,
    iconSize: size * 0.62,
    onTap: onTap ?? () => Navigator.of(context).maybePop(),
  );
}
