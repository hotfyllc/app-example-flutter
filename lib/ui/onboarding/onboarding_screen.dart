import 'package:flutter/material.dart';
import 'package:hotfy_sdk/hotfy_sdk.dart';

import '../../theme/colors.dart';
import '../../theme/dimens.dart';
import '../../theme/typography.dart';
import '../components/primary_button.dart';
import '../components/pulse_icon.dart';
import '../components/pulsing_icon.dart';
import '../components/step_dots.dart';

class _Page {
  const _Page(this.icon, this.title, this.body, {this.tinted = true});
  final String icon;
  final String title;
  final String body;
  final bool tinted;
}

const List<_Page> _pages = [
  _Page(
    'ic_dumbbell',
    'Train with intent',
    'Pick a goal and Pulse builds a focused daily session designed around exactly what you want.',
  ),
  _Page(
    'ic_checklist',
    'Check off every set',
    'Tap exercises as you finish them. Your session stays in sync, set by set, no clutter.',
    tinted: false,
  ),
  _Page(
    'ic_bolt',
    'Build your streak',
    'Earn points for every rep and keep your daily streak alive. Momentum you can see.',
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onFinish});

  final VoidCallback onFinish;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void initState() {
    super.initState();
    Hotfy.screen('onboarding_etapa_1');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() => _page = page);
    Hotfy.screen('onboarding_etapa_${page + 1}');
  }

  Future<void> _advance() async {
    final step = _page + 1;
    await showInterstitial('onboarding_etapa_$step');
    if (!mounted) return;
    if (_page < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      widget.onFinish();
    }
  }

  void _back() {
    _controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _page == _pages.length - 1;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(left: 26, right: 26, top: 8, bottom: 34),
        child: Column(
          children: [
            SizedBox(
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: PulseColors.accentSoft,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        alignment: Alignment.center,
                        child: const PulseIcon('ic_waveform', size: 18, color: PulseColors.accent),
                      ),
                      const SizedBox(width: 10),
                      const Text('PULSE', style: PulseText.brand),
                    ],
                  ),
                  AnimatedOpacity(
                    opacity: isLast ? 0 : 1,
                    duration: const Duration(milliseconds: 200),
                    child: GestureDetector(
                      onTap: isLast ? null : widget.onFinish,
                      behavior: HitTestBehavior.opaque,
                      child: const Text('Skip', style: PulseText.skip),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, i) {
                  final page = _pages[i];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PulsingIcon(icon: page.icon, tinted: page.tinted),
                      const SizedBox(height: 30),
                      Text(page.title, style: PulseText.onboardingTitle, textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 300),
                        child: Text(page.body, style: PulseText.body, textAlign: TextAlign.center),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            StepDots(count: _pages.length, active: _page),
            const SizedBox(height: 26),
            Row(
              children: [
                if (_page > 0) ...[
                  _BackButton(onTap: _back),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: PrimaryButton(
                    label: isLast ? 'Get started' : 'Next',
                    onPressed: _advance,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: PulseDimens.touchTarget,
      height: PulseDimens.touchTarget,
      child: Material(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
        child: InkWell(
          borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(PulseDimens.radiusButton),
              border: Border.all(color: PulseColors.white10, width: 1),
            ),
            alignment: Alignment.center,
            child: const PulseIcon('ic_arrow_left', size: 20, color: PulseColors.textSecondary),
          ),
        ),
      ),
    );
  }
}
