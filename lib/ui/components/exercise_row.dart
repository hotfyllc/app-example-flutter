import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';
import 'pulse_icon.dart';

class ExerciseRow extends StatelessWidget {
  const ExerciseRow({
    super.key,
    required this.name,
    required this.meta,
    required this.points,
    required this.done,
    required this.onTap,
  });

  final String name;
  final String meta;
  final int points;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: done ? PulseColors.accent08 : PulseColors.surface,
        borderRadius: BorderRadius.circular(PulseDimens.radiusCardSm),
        border: Border.all(
          color: done ? PulseColors.accent30 : PulseColors.white06,
          width: PulseDimens.hairline,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(PulseDimens.radiusCardSm),
        child: InkWell(
          borderRadius: BorderRadius.circular(PulseDimens.radiusCardSm),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Row(
              children: [
                Container(
                  width: PulseDimens.checkCircle,
                  height: PulseDimens.checkCircle,
                  decoration: BoxDecoration(
                    color: done ? PulseColors.accent : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: done ? PulseColors.accent : PulseColors.white18,
                      width: 2,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: done
                      ? const PulseIcon('ic_check', size: 14, color: PulseColors.onAccent)
                      : null,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: done
                            ? PulseText.exerciseName.copyWith(
                                color: PulseColors.textDone,
                                decoration: TextDecoration.lineThrough,
                                decorationColor: PulseColors.textDone,
                              )
                            : PulseText.exerciseName,
                      ),
                      const SizedBox(height: 2),
                      Text(meta, style: PulseText.meta),
                    ],
                  ),
                ),
                Text('+$points', style: PulseText.points),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
