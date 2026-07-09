import 'package:hotfy_sdk/hotfy_sdk.dart';

const String _appOpenUnit = 'ca-app-pub-3940256099942544/9257395921';
const String _interstitialUnit = 'ca-app-pub-3940256099942544/1033173712';
const String _bannerUnit = 'ca-app-pub-3940256099942544/6300978111';
const String _rewardedUnit = 'ca-app-pub-3940256099942544/5224354917';

AdsResolvedConfig buildFallbackConfig() {
  return const AdsResolvedConfig(
    segment: 'fallback',
    priority: null,
    adUnits: ResolvedAdUnits(
      appOpen: _appOpenUnit,
      appOpenType: BootAdType.appOpen,
      screens: {
        'onboarding_etapa_1': ScreenAdUnits(interstitial: _interstitialUnit),
        'onboarding_etapa_2': ScreenAdUnits(interstitial: _interstitialUnit),
        'onboarding_etapa_3': ScreenAdUnits(interstitial: _interstitialUnit),
        'goals': ScreenAdUnits(banner: _bannerUnit),
        'progress': ScreenAdUnits(rewarded: _rewardedUnit),
      },
    ),
    appOpenOnForeground: false,
    appOpenCooldownMinutes: 0,
    isActive: true,
    cacheTtl: 300,
  );
}
