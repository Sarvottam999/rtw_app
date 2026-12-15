import 'package:flutter/material.dart';

import '../constants/app_dimens.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'pressable_scale.dart';

/// Full-width filled CTA with label and optional trailing arrow.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color = AppColors.lime,
    this.showArrow = true,
    this.height = AppDimens.buttonHeight,
    this.radius = 16,
  });

  final String label;
  final VoidCallback? onTap;
  final Color color;
  final bool showArrow;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        height: height,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppText.inter(
                17,
                weight: FontWeight.w600,
                color: AppColors.onLime,
              ),
            ),
            if (showArrow) ...[
              const SizedBox(width: 10),
              const Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.onLime,
                size: 22,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
