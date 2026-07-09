import 'package:flutter/material.dart';

import '../../theme/colors.dart';

class StepDots extends StatelessWidget {
  const StepDots({super.key, required this.count, required this.active});

  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == active;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 26 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: isActive ? PulseColors.accent : PulseColors.white18,
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}
