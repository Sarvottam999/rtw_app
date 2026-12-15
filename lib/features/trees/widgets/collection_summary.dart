import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/glass_card.dart';
import '../models/tree.dart';
import '../providers/trees_provider.dart';

class CollectionSummary extends StatelessWidget {
  const CollectionSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TreesProvider>();
    const stages = [
      (GrowthStage.sprout, 'Sprout'),
      (GrowthStage.sapling, 'Saplings'),
      (GrowthStage.young, 'Young'),
      (GrowthStage.mature, 'Mature'),
    ];
    return GlassCard(
      color: const Color(0xFF2A2A2D),
      opacity: 0.55,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your growing collection',
            style: AppText.inter(16, weight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            '${p.noStageCount} trees have no growth stage set',
            style: AppText.inter(12, color: const Color(0xFFB5B8BC)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (var i = 0; i < stages.length; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(
                  child: _StatBox(
                    value: p.countStage(stages[i].$1),
                    label: stages[i].$2,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.value, required this.label});
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 66),
      padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
      decoration: BoxDecoration(
        color: const Color(0x4DFFFFFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$value', style: AppText.inter(20, weight: FontWeight.w500)),
          Text(label, style: AppText.inter(11, color: const Color(0xFFD0D2D5))),
        ],
      ),
    );
  }
}
