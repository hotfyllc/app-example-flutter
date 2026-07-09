import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';
import 'pulse_icon.dart';

class GoalCard extends StatelessWidget {
  const GoalCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(PulseDimens.radiusCard),
        border: Border.all(
          color: selected ? PulseColors.accent : PulseColors.white06,
          width: selected ? PulseDimens.borderSelected : PulseDimens.hairline,
        ),
        boxShadow: selected
            ? const [
                BoxShadow(
                  color: PulseColors.accentSoft,
                  spreadRadius: 3,
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(PulseDimens.radiusCard),
        child: InkWell(
          borderRadius: BorderRadius.circular(PulseDimens.radiusCard),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: PulseDimens.goalIcon,
                  height: PulseDimens.goalIcon,
                  decoration: BoxDecoration(
                    color: PulseColors.accentSoft,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  alignment: Alignment.center,
                  child: PulseIcon(icon, size: 26, color: PulseColors.accent),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: PulseText.goalName),
                      const SizedBox(height: 2),
                      Text(subtitle, style: PulseText.cardSub),
                    ],
                  ),
                ),
                if (selected)
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: PulseColors.accent,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const PulseIcon('ic_check', size: 14, color: PulseColors.onAccent),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
