import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/pressable_scale.dart';

class NavDestination {
  const NavDestination(this.label, this.icon);
  final String label;
  final IconData icon;
}

const navDestinations = [
  NavDestination('Home', Icons.home_outlined),
  NavDestination('Challenges', Icons.flag_outlined),
  NavDestination('Impact', Icons.eco_outlined),
  NavDestination('Rewards', Icons.card_giftcard_outlined),
  NavDestination('Store', Icons.storefront_outlined),
];

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.index, required this.onTap});
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.navBg,
        border: Border(top: BorderSide(color: Color(0x26FFFFFF))),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              for (var i = 0; i < navDestinations.length; i++)
                Expanded(
                  child: _NavItem(
                    item: navDestinations[i],
                    selected: i == index,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });
  final NavDestination item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.green : const Color(0xFFB5B8BC);
    return PressableScale(
      onTap: onTap,
      scale: 0.92,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            width: selected ? 58 : 30,
            height: 32,
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF173225) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(item.icon, color: color, size: 24),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: AppText.inter(
              11,
              weight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? AppColors.green : const Color(0xFFD0D2D5),
            ),
          ),
        ],
      ),
    );
  }
}
