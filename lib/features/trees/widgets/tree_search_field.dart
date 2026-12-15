import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../providers/trees_provider.dart';

class TreeSearchField extends StatelessWidget {
  const TreeSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0x66FFFFFF).withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x4DFFFFFF)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: Color(0xFFD0D2D5), size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: context.read<TreesProvider>().setQuery,
              cursorColor: AppColors.green,
              style: AppText.inter(14),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Search your trees',
                hintStyle: AppText.inter(14, color: const Color(0xFFC4C6CA)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
