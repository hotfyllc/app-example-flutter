import 'package:flutter/material.dart';
import 'package:hotfy_sdk/hotfy_sdk.dart';

import '../domain/goal.dart';
import '../state/pulse_controller.dart';
import '../theme/colors.dart';
import 'components/bottom_nav_bar.dart';
import 'goals/goals_screen.dart';
import 'onboarding/onboarding_screen.dart';
import 'progress/progress_screen.dart';
import 'workout/today_screen.dart';

enum _Route { onboarding, goals, today, progress }

class PulseApp extends StatefulWidget {
  const PulseApp({super.key, required this.controller});

  final PulseController controller;

  @override
  State<PulseApp> createState() => _PulseAppState();
}

class _PulseAppState extends State<PulseApp> {
  late _Route _route;
  bool _loading = false;

  PulseController get _c => widget.controller;

  @override
  void initState() {
    super.initState();
    _route = _startRoute();
    _trackScreen(_route);
  }

  _Route _startRoute() {
    if (!_c.onboarded) return _Route.onboarding;
    if (_c.goal == null) return _Route.goals;
    return _Route.today;
  }

  void _trackScreen(_Route route) {
    switch (route) {
      case _Route.goals:
        Hotfy.screen('goals');
        break;
      case _Route.today:
        Hotfy.screen('today');
        break;
      case _Route.progress:
        Hotfy.screen('progress');
        break;
      case _Route.onboarding:
        break;
    }
  }

  void _go(_Route route) {
    setState(() => _route = route);
    _trackScreen(route);
  }

  void _onFinishOnboarding() {
    _c.finishOnboarding();
    _go(_c.goal == null ? _Route.goals : _Route.today);
  }

  void _onPickGoal(Goal goal) {
    _c.chooseGoal(goal);
    _go(_Route.today);
  }

  Future<void> _onChangeGoal() async {
    setState(() => _loading = true);
    await showRewarded(screenKey: 'progress');
    if (!mounted) return;
    setState(() => _loading = false);
    _go(_Route.goals);
  }

  Future<void> _onReset() async {
    await _c.resetAll();
    if (!mounted) return;
    _go(_Route.onboarding);
  }

  void _onNavTap(int index) {
    switch (index) {
      case 0:
        _go(_c.goal == null ? _Route.goals : _Route.today);
        break;
      case 1:
        _go(_Route.progress);
        break;
      case 2:
        _go(_Route.goals);
        break;
    }
  }

  int get _navIndex {
    switch (_route) {
      case _Route.today:
        return 0;
      case _Route.progress:
        return 1;
      case _Route.goals:
        return 2;
      case _Route.onboarding:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PulseColors.background,
      body: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          return Stack(
            children: [
              Positioned.fill(child: _body()),
              if (_loading)
                const Positioned.fill(
                  child: ColoredBox(
                    color: PulseColors.loadingScrim,
                    child: Center(
                      child: CircularProgressIndicator(color: PulseColors.accent),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      bottomNavigationBar: _route == _Route.onboarding
          ? null
          : BottomNavBar(currentIndex: _navIndex, onTap: _onNavTap),
    );
  }

  Widget _body() {
    switch (_route) {
      case _Route.onboarding:
        return OnboardingScreen(onFinish: _onFinishOnboarding);
      case _Route.goals:
        return GoalsScreen(selected: _c.goal, onPick: _onPickGoal);
      case _Route.today:
        return TodayScreen(controller: _c);
      case _Route.progress:
        return ProgressScreen(
          controller: _c,
          onChangeGoal: _onChangeGoal,
          onReset: _onReset,
        );
    }
  }
}
