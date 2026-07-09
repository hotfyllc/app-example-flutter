import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';
import 'pulse_icon.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: PulseDimens.touchTarget,
      child: Material(
        color: PulseColors.accent,
        borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
        child: InkWell(
          borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: PulseText.buttonLabel),
              const SizedBox(width: 8),
              const PulseIcon('ic_arrow_right', size: 18, color: PulseColors.onAccent),
            ],
          ),
        ),
      ),
    );
  }
}
