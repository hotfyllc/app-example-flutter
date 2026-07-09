import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../state/pulse_controller.dart';
import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';

class WeekBarChart extends StatelessWidget {
  const WeekBarChart({super.key, required this.bars});

  final List<DayBar> bars;

  @override
  Widget build(BuildContext context) {
    final maxPoints = bars.fold<int>(0, (m, b) => math.max(m, b.points));
    final scale = math.max(kWeekMinScale, maxPoints);

    return Column(
      children: [
        SizedBox(
          height: PulseDimens.weekChartHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < bars.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: _bar(bars[i], scale)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (var i = 0; i < bars.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: Center(
                  child: Text(
                    bars[i].letter,
                    style: PulseText.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: bars[i].isToday ? PulseColors.accent : PulseColors.textMuted,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _bar(DayBar bar, int scale) {
    final fraction = bar.points <= 0 ? 0.0 : (bar.points / scale).clamp(0.05, 1.0);
    final height = math.max(PulseDimens.weekBarMinHeight, PulseDimens.weekChartHeight * fraction);
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: bar.isToday ? PulseColors.accent : PulseColors.accent30,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
