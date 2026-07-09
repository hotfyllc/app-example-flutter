import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hotfy_debug_console/hotfy_debug_console.dart';
import 'package:hotfy_sdk/hotfy_sdk.dart';

import 'ads/hotfy_ads.dart';
import 'data/preferences_store.dart';
import 'debug/debug_actions.dart';
import 'state/pulse_controller.dart';
import 'theme/colors.dart';
import 'theme/theme.dart';
import 'ui/app.dart';

const int _wrapperWaitMs = 2000;
const int _bootAdBudgetMs = 4000;

void main() {
  DebugLogCapture.runZonedCapture(() async {
    WidgetsFlutterBinding.ensureInitialized();

    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: PulseColors.background,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ));

    final store = await PreferencesStore.create();
    final controller = PulseController(store);

    await initHotfy();

    final deadline = DateTime.now().add(const Duration(milliseconds: _wrapperWaitMs));
    while (!Hotfy.isReady() && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    await loadAndShowBootAd(timeoutMs: _bootAdBudgetMs);

    runApp(PulseRoot(controller: controller));
  }, enabled: true);
}

class PulseRoot extends StatelessWidget {
  const PulseRoot({super.key, required this.controller});

  final PulseController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pulse',
      debugShowCheckedModeBanner: false,
      theme: buildPulseTheme(),
      builder: (context, child) => DebugConsole(
        enabled: true,
        version: 'sdk ${Hotfy.version}',
        actions: buildDebugActions(),
        segments: buildSegmentControl(),
        child: child ?? const SizedBox.shrink(),
      ),
      home: PulseApp(controller: controller),
    );
  }
}
