import 'package:flutter/material.dart';
import 'package:hotfy_sdk/hotfy_sdk.dart';

import '../../domain/goal.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';
import '../components/goal_card.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key, required this.selected, required this.onPick});

  final Goal? selected;
  final ValueChanged<Goal> onPick;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: PulseDimens.screenH,
          right: PulseDimens.screenH,
          top: PulseDimens.screenTop + 14,
          bottom: 26,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Step 1', style: PulseText.overline),
            const SizedBox(height: 8),
            const Text('Choose your goal', style: PulseText.screenTitle),
            const SizedBox(height: 8),
            const Text(
              'This shapes your daily session. Switch it anytime.',
              style: PulseText.bodySmall,
            ),
            const SizedBox(height: 26),
            GoalCard(
              icon: 'ic_flame',
              title: 'Shred',
              subtitle: 'Burn fat · stay lean',
              selected: selected == Goal.cut,
              onTap: () => onPick(Goal.cut),
            ),
            const SizedBox(height: 14),
            GoalCard(
              icon: 'ic_dumbbell',
              title: 'Build Muscle',
              subtitle: 'Strength · hypertrophy',
              selected: selected == Goal.build,
              onTap: () => onPick(Goal.build),
            ),
            const SizedBox(height: 14),
            GoalCard(
              icon: 'ic_heart',
              title: 'Stay Active',
              subtitle: 'Balanced · sustainable',
              selected: selected == Goal.maintain,
              onTap: () => onPick(Goal.maintain),
            ),
            const SizedBox(height: 20),
            const Center(
              child: AdBanner(
                screenKey: 'goals',
                size: AdBannerSize.largeBanner,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
