import 'dart:convert';

import 'package:hotfy_debug_console/hotfy_debug_console.dart';
import 'package:hotfy_sdk/hotfy_sdk.dart';

List<DebugAction> buildDebugActions() {
  return [
    DebugAction(
      label: 'Wrapper config',
      revealLogs: true,
      onPress: () {
        final cfg = Hotfy.getConfig();
        final json = cfg == null
            ? 'null'
            : const JsonEncoder.withIndent('  ').convert(cfg.toJson());
        print('[debug] Hotfy.getConfig():\n$json');
        print('[debug] isActive=${Hotfy.isActive()} isReady=${Hotfy.isReady()}'
            ' segment=${Hotfy.getSegment() ?? '(none)'}');
      },
    ),
    DebugAction(
      label: 'Refresh wrapper',
      revealLogs: true,
      onPress: () async {
        await Hotfy.refresh();
        print('[debug] Wrapper refreshed: segment=${Hotfy.getSegment() ?? '(none)'}. '
            'Reopen screens to repull ad units.');
      },
    ),
    DebugAction(
      label: 'CDP anonymous id',
      revealLogs: true,
      onPress: () {
        print('[debug] anonymousId: ${Hotfy.getAnonymousId()}');
        print('[debug] userId: ${Hotfy.getUserId() ?? '(not identified)'}');
      },
    ),
  ];
}

SegmentControl buildSegmentControl() => SegmentControl(
      current: Hotfy.getSegmentOverride() ?? Hotfy.getSegment(),
      options: availableSegments,
      onSelect: (slug) => Hotfy.setSegmentOverride(slug),
    );
