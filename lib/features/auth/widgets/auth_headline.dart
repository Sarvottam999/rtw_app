import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Big two-line title: white first line, green second line.
class AuthHeadline extends StatelessWidget {
  const AuthHeadline({
    super.key,
    required this.white,
    required this.green,
    this.trailing,
  });
  final String white;
  final String green;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final style = AppText.inter(36, weight: FontWeight.w700, height: 1.1);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: '$white\n'),
          TextSpan(
            text: green,
            style: style.copyWith(color: AppColors.green),
          ),
          if (trailing != null) TextSpan(text: trailing),
        ],
      ),
      style: style,
    );
  }
}
