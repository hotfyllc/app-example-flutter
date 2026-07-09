import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import 'pulse_icon.dart';

class PulsingIcon extends StatefulWidget {
  const PulsingIcon({super.key, required this.icon, this.tinted = true});

  final String icon;
  final bool tinted;

  @override
  State<PulsingIcon> createState() => _PulsingIconState();
}

class _PulsingIconState extends State<PulsingIcon> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _glow;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..repeat(reverse: true);
    _glow = Tween<double>(begin: 0.55, end: 0.9).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: PulseDimens.onboardingHalo,
      height: PulseDimens.onboardingHalo,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _glow,
            builder: (context, child) {
              return Container(
                width: PulseDimens.onboardingHalo,
                height: PulseDimens.onboardingHalo,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    radius: 0.62,
                    colors: [
                      PulseColors.accent.withValues(alpha: _glow.value * 0.55),
                      PulseColors.accent.withValues(alpha: 0),
                    ],
                    stops: const [0.0, 1.0],
                  ),
                ),
              );
            },
          ),
          Container(
            width: 162,
            height: 162,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: PulseColors.accent18, width: 1),
            ),
          ),
          Container(
            width: PulseDimens.onboardingCore,
            height: PulseDimens.onboardingCore,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: PulseColors.onboardingCore,
              border: Border.all(color: PulseColors.accent, width: 1.5),
            ),
            alignment: Alignment.center,
            child: PulseIcon(
              widget.icon,
              size: 54,
              color: PulseColors.accent,
              tinted: widget.tinted,
            ),
          ),
        ],
      ),
    );
  }
}
