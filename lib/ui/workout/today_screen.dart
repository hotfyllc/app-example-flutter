import 'package:flutter/material.dart';

import '../../state/pulse_controller.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';
import '../components/exercise_row.dart';
import '../components/progress_ring.dart';
import '../components/pulse_icon.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key, required this.controller});

  final PulseController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: PulseDimens.screenH,
          right: PulseDimens.screenH,
          top: PulseDimens.screenTop + 12,
          bottom: 26,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(c),
            const SizedBox(height: 20),
            _progressCard(c),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Today's session", style: PulseText.overline.copyWith(color: PulseColors.textMuted)),
                if (c.goal != null) _goalChip(c.goal!.label),
              ],
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < c.exercises.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              ExerciseRow(
                name: c.exercises[i].name,
                meta: c.exercises[i].meta,
                points: c.exercises[i].points,
                done: c.isDone(c.exercises[i].id),
                onTap: () => c.toggle(c.exercises[i].id),
              ),
            ],
            if (c.allDone) ...[
              const SizedBox(height: 16),
              _completeBanner(c),
            ],
          ],
        ),
      ),
    );
  }

  Widget _header(PulseController c) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.greeting, style: PulseText.greeting),
            const SizedBox(height: 3),
            const Text('Today', style: PulseText.screenTitle),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: PulseColors.accentSoft,
            borderRadius: BorderRadius.circular(999),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          child: Row(
            children: [
              const PulseIcon('ic_flame_solid', size: 15, color: PulseColors.accent),
              const SizedBox(width: 6),
              Text('${c.streak}', style: PulseText.streakValue),
            ],
          ),
        ),
      ],
    );
  }

  Widget _progressCard(PulseController c) {
    return Container(
      decoration: BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(PulseDimens.radiusCardLg),
        border: Border.all(color: PulseColors.white06, width: PulseDimens.hairline),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          ProgressRing(fraction: c.fraction, percent: c.percent),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.headline, style: PulseText.cardTitle),
                const SizedBox(height: 4),
                Text('${c.doneCount} of ${c.total} exercises complete', style: PulseText.cardSub),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: PulseColors.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const PulseIcon('ic_bolt', size: 13, color: PulseColors.accent),
                      const SizedBox(width: 6),
                      Text('${c.pointsToday}', style: PulseText.pointsChip),
                      const SizedBox(width: 5),
                      const Text('pts today', style: PulseText.label12),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _goalChip(String label) {
    return Container(
      decoration: BoxDecoration(
        color: PulseColors.accentSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Text(label, style: PulseText.chip),
    );
  }

  Widget _completeBanner(PulseController c) {
    return Container(
      decoration: BoxDecoration(
        color: PulseColors.accentSoft,
        borderRadius: BorderRadius.circular(PulseDimens.radiusCardSm),
        border: Border.all(color: PulseColors.accent30, width: PulseDimens.hairline),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const PulseIcon('ic_bolt', size: 22, color: PulseColors.accent),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Session complete', style: PulseText.bannerTitle),
                const SizedBox(height: 2),
                Text('+$kBonusPoints bonus · streak extended to ${c.streak} days', style: PulseText.meta),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
