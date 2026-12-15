import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../models/tree.dart';

class TreeCard extends StatelessWidget {
  const TreeCard({
    super.key,
    required this.tree,
    required this.onTap,
    required this.onWater,
  });
  final TreeItem tree;
  final VoidCallback onTap;
  final VoidCallback onWater;

  @override
  Widget build(BuildContext context) {
    final sprout = tree.stage == GrowthStage.sprout;
    return PressableScale(
      onTap: onTap,
      scale: 0.985,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF28282B).withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0x40FFFFFF)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E5A40).withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0x4D37C26E)),
                    ),
                    child: const Icon(
                      Icons.eco_outlined,
                      color: AppColors.green,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                tree.name,
                                style: AppText.inter(
                                  16,
                                  weight: FontWeight.w600,
                                  color: AppColors.green,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: Color(0xFFD0D2D5),
                              size: 20,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Species: ${tree.species}',
                          style: AppText.inter(
                            12,
                            color: const Color(0xFFB5B8BC),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Planted ${tree.planted}',
                          style: AppText.inter(
                            12,
                            color: const Color(0xFFB5B8BC),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                tree.age,
                                style: AppText.inter(
                                  12,
                                  weight: FontWeight.w500,
                                ),
                              ),
                            ),
                            _StagePill(label: tree.stage.label, sprout: sprout),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOut,
              alignment: Alignment.topCenter,
              child: tree.needsWater
                  ? _WateringBar(onWater: onWater)
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _StagePill extends StatelessWidget {
  const _StagePill({required this.label, required this.sprout});
  final String label;
  final bool sprout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0x33FFFFFF).withValues(alpha: 0.1),
        border: Border.all(color: const Color(0x66FFFFFF)),
      ),
      child: Text(
        label,
        style: AppText.inter(
          11,
          color: sprout ? AppColors.green : const Color(0xFFD9DBDD),
        ),
      ),
    );
  }
}

class _WateringBar extends StatelessWidget {
  const _WateringBar({required this.onWater});
  final VoidCallback onWater;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.wateringBar,
      padding: const EdgeInsets.fromLTRB(14, 8, 12, 8),
      child: Row(
        children: [
          const Icon(
            Icons.water_drop_outlined,
            color: Color(0xFF749EE6),
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Watering due',
              style: AppText.inter(12, color: const Color(0xFF749EE6)),
            ),
          ),
          PressableScale(
            onTap: onWater,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
              decoration: BoxDecoration(
                color: AppColors.blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Water now',
                style: AppText.inter(13, weight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
