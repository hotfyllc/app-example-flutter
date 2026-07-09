import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';

class ProgressRing extends StatelessWidget {
  const ProgressRing({super.key, required this.fraction, required this.percent});

  final double fraction;
  final int percent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: PulseDimens.ringSize,
      height: PulseDimens.ringSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: fraction),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return CustomPaint(
                size: const Size(PulseDimens.ringSize, PulseDimens.ringSize),
                painter: _RingPainter(value),
              );
            },
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$percent%', style: PulseText.ringPercent),
              const Text('done', style: PulseText.caption),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.fraction);

  final double fraction;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - PulseDimens.ringStroke) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = PulseDimens.ringStroke
      ..color = PulseColors.ringTrack;
    canvas.drawCircle(center, radius, track);

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = PulseDimens.ringStroke
      ..strokeCap = StrokeCap.round
      ..color = PulseColors.accent;
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * fraction, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) => oldDelegate.fraction != fraction;
}
