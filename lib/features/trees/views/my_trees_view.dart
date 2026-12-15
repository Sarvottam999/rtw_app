import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_dimens.dart';
import '../../../core/routes/app_page_route.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_back_button.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../../core/widgets/space_background.dart';
import '../../shell/views/placeholder_view.dart';
import '../providers/trees_provider.dart';
import '../widgets/collection_summary.dart';
import '../widgets/filter_chips.dart';
import '../widgets/tree_card.dart';
import '../widgets/tree_search_field.dart';

/// "My trees" screen. Used standalone (with back) and inside the shell tab.
class MyTreesView extends StatelessWidget {
  const MyTreesView({super.key, this.standalone = true, this.onBack});

  /// Back action when embedded in the shell (no route to pop).
  final VoidCallback? onBack;

  /// true: pushed from the profile menu (own scaffold, no bottom nav).
  /// false: embedded in the shell's Impact tab.
  final bool standalone;

  @override
  Widget build(BuildContext context) {
    final body = SpaceBackground(
      child: SafeArea(
        bottom: standalone,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.pagePadding,
                12,
                AppDimens.pagePadding,
                14,
              ),
              child: _Header(
                onBack: onBack,
                onAdd: () => Navigator.of(context).push(
                  AppPageRoute(
                    kind: TransitionKind.slideUp,
                    builder: (_) => const PlaceholderView(title: 'Add a tree'),
                  ),
                ),
              ),
            ),
            const Expanded(child: _TreeList()),
          ],
        ),
      ),
    );
    return standalone
        ? Scaffold(backgroundColor: AppColors.spaceBg, body: body)
        : body;
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onAdd, this.onBack});
  final VoidCallback onAdd;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: AppBackButton(size: 40, onTap: onBack),
          ),
          Text('My trees', style: AppText.inter(20, weight: FontWeight.w600)),
          Align(
            alignment: Alignment.centerRight,
            child: PressableScale(
              onTap: onAdd,
              scale: 0.92,
              child: Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.lime,
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: AppColors.onLime,
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TreeList extends StatelessWidget {
  const _TreeList();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TreesProvider>();
    final items = p.visible;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.pagePadding,
        0,
        AppDimens.pagePadding,
        24,
      ),
      itemCount: items.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return const Column(
            children: [
              CollectionSummary(),
              SizedBox(height: 16),
              TreeSearchField(),
              SizedBox(height: 12),
              Align(alignment: Alignment.centerLeft, child: FilterChips()),
              SizedBox(height: 12),
            ],
          );
        }
        final t = items[i - 1];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TreeCard(
            key: ValueKey(t.id),
            tree: t,
            onTap: () => Navigator.of(context).push(
              AppPageRoute(builder: (_) => PlaceholderView(title: t.name)),
            ),
            onWater: () {
              p.waterTree(t.id);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text('${t.name} watered 💧')));
            },
          ),
        );
      },
    );
  }
}
