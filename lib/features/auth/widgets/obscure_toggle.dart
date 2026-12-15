import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class ObscureToggle extends StatelessWidget {
  const ObscureToggle({super.key, required this.obscure, required this.onTap});
  final bool obscure;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Icon(
        obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: AppColors.textMuted,
        size: 20,
      ),
    ),
  );
}
