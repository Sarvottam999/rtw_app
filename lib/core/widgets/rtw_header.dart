import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_back_button.dart';

/// "RTW / REVIVE THE WORLD" header with a back button on the left.
class RtwHeader extends StatelessWidget {
  const RtwHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Align(alignment: Alignment.centerLeft, child: AppBackButton()),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'RTW',
                style: AppText.inter(
                  20,
                  weight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'REVIVE THE WORLD',
                style: AppText.inter(
                  8,
                  weight: FontWeight.w400,
                  color: AppColors.textHint,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
