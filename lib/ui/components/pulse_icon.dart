import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PulseIcon extends StatelessWidget {
  const PulseIcon(
    this.name, {
    super.key,
    required this.size,
    this.color,
    this.tinted = true,
  });

  final String name;
  final double size;
  final Color? color;
  final bool tinted;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? Colors.white;
    return SvgPicture.asset(
      'assets/icons/$name.svg',
      width: size,
      height: size,
      theme: tinted ? SvgTheme(currentColor: tint) : const SvgTheme(),
    );
  }
}
