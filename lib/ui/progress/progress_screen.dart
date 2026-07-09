import 'package:flutter/material.dart';

import '../../state/pulse_controller.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';
import '../components/pulse_icon.dart';
import '../components/stat_card.dart';
import '../components/week_bar_chart.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.controller,
    required this.onChangeGoal,
    required this.onReset,
  });

  final PulseController controller;
  final VoidCallback onChangeGoal;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final c = controller;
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
            const Text('Progress', style: PulseText.screenTitle),
            const SizedBox(height: 20),
            _heroCard(c),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: StatCard(value: '${c.streak}', label: 'Day streak')),
                const SizedBox(width: 12),
                Expanded(child: StatCard(value: '${c.workouts}', label: 'Workouts')),
                const SizedBox(width: 12),
                Expanded(child: StatCard(value: '${c.pointsToday}', label: 'Today')),
              ],
            ),
            const SizedBox(height: 14),
            _weekCard(c),
            const SizedBox(height: 14),
            _currentGoalRow(c),
            const SizedBox(height: 26),
            _resetButton(),
          ],
        ),
      ),
    );
  }

  Widget _heroCard(PulseController c) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [PulseColors.heroGradientTop, PulseColors.surface],
        ),
        borderRadius: BorderRadius.circular(PulseDimens.radiusCardLg),
        border: Border.all(color: PulseColors.accent18, width: PulseDimens.hairline),
      ),
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total score',
            style: PulseText.cardSub.copyWith(fontWeight: FontWeight.w600, color: PulseColors.accent),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('${c.totalScore}', style: PulseText.heroNumber),
              const SizedBox(width: 6),
              Text(
                'pts',
                style: PulseText.body.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _weekCard(PulseController c) {
    return Container(
      decoration: BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(PulseDimens.radiusCardLg),
        border: Border.all(color: PulseColors.white06, width: PulseDimens.hairline),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('This week', style: PulseText.overline.copyWith(color: PulseColors.textMuted)),
          const SizedBox(height: 18),
          WeekBarChart(bars: c.weekBars()),
        ],
      ),
    );
  }

  Widget _currentGoalRow(PulseController c) {
    return Material(
      color: PulseColors.surface,
      borderRadius: BorderRadius.circular(PulseDimens.radiusCard),
      child: InkWell(
        borderRadius: BorderRadius.circular(PulseDimens.radiusCard),
        onTap: onChangeGoal,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(PulseDimens.radiusCard),
            border: Border.all(color: PulseColors.white06, width: PulseDimens.hairline),
          ),
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: PulseColors.accentSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const PulseIcon('ic_target', size: 22, color: PulseColors.accent),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Current goal', style: PulseText.statLabel),
                    const SizedBox(height: 2),
                    Text(c.goal?.label ?? '', style: PulseText.cardTitle),
                  ],
                ),
              ),
              const Text('Change', style: PulseText.action),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resetButton() {
    return SizedBox(
      height: PulseDimens.resetButtonHeight,
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
        child: InkWell(
          borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
          onTap: onReset,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
              border: Border.all(color: PulseColors.white08, width: PulseDimens.hairline),
            ),
            alignment: Alignment.center,
            child: const Text('Reset all progress', style: PulseText.button),
          ),
        ),
      ),
    );
  }
}
