import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../providers/trees_provider.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TreesProvider>();
    return Row(
      children: [
        _Chip(
          label: 'All trees · ${p.totalCount}',
          selected: p.filter == TreeFilter.all,
          onTap: () => p.setFilter(TreeFilter.all),
        ),
        const SizedBox(width: 10),
        _Chip(
          label: 'Needs care · ${p.needsCareCount}',
          selected: p.filter == TreeFilter.needsCare,
          onTap: () => p.setFilter(TreeFilter.needsCare),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF3A3A3E)
              : const Color(0xFF2A2A2D).withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.green : const Color(0x4DFFFFFF),
          ),
        ),
        child: Text(label, style: AppText.inter(12, weight: FontWeight.w500)),
      ),
    );
  }
}
