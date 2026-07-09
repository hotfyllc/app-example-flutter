import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../theme/typography.dart';
import 'pulse_icon.dart';

class NavItem {
  const NavItem(this.icon, this.label);
  final String icon;
  final String label;
}

const List<NavItem> kNavItems = [
  NavItem('ic_dumbbell', 'Today'),
  NavItem('ic_bars', 'Progress'),
  NavItem('ic_target', 'Goal'),
];

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xD90A0B0D),
        border: Border(top: BorderSide(color: PulseColors.white06, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          child: Row(
            children: [
              for (var i = 0; i < kNavItems.length; i++)
                Expanded(child: _tab(i)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(int index) {
    final item = kNavItems[index];
    final active = index == currentIndex;
    final color = active ? PulseColors.accent : PulseColors.textMuted;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PulseIcon(item.icon, size: 22, color: color),
          const SizedBox(height: 5),
          Text(item.label, style: PulseText.navLabel.copyWith(color: color)),
        ],
      ),
    );
  }
}
