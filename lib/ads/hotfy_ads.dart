import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hotfy_sdk/hotfy_sdk.dart';

import 'fallback_config.dart';
import 'hotfy_config.dart';

Future<void> initHotfy() async {
  await MobileAds.instance.initialize();

  _registerAdListeners();

  await Hotfy.init(
    SdkConfig(
      apiKey: hotfyApiKey,
      ads: AdsConfig(
        useTestAds: true,
        debug: true,
        fallbackConfig: buildFallbackConfig(),
      ),
      analytics: AnalyticsConfig(debug: true),
    ),
  );

  startAdPreload();
}

void _registerAdListeners() {
  Hotfy.on<AdShowEvent>(AdEventName.show, (e) {
    print('[info] ad show: ${e.format.name} · ${e.screenKey} · ${e.adUnitId}');
  });
  Hotfy.on<AdClickEvent>(AdEventName.click, (e) {
    print('[info] ad click: ${e.format.name} · ${e.screenKey}');
  });
  Hotfy.on<AdErrorEvent>(AdEventName.error, (e) {
    print('[error] ad error: ${e.format.name} · ${e.screenKey} · ${e.reason}');
  });
  Hotfy.on<AdSkipEvent>(AdEventName.skip, (e) {
    print('[warn] ad skip: ${e.format.name} · ${e.screenKey} · ${e.reason}');
  });
  Hotfy.on<AdImpressionEvent>(AdEventName.impression, (e) {
    Hotfy.trackAdImpression(AdImpressionData(
      revenueMicros: e.revenueMicros ?? 0,
      currency: e.currency ?? 'USD',
      precision: e.precision ?? 'ESTIMATED',
      adUnitId: e.adUnitId,
      adSource: e.network.name,
      adFormat: e.format.name,
    ));
  });
}
