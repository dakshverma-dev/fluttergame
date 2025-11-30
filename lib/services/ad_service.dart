import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart';
import '../utils/constants.dart';

/// Service to manage AdMob interstitial ads
class AdService {
  static final AdService _instance = AdService._internal();
  factory AdService() => _instance;
  AdService._internal();

  InterstitialAd? _interstitialAd;
  bool _isAdLoaded = false;
  int _scenesSinceLastAd = 0;

  /// Initialize AdMob
  Future<void> initialize() async {
    // Skip ad initialization on web for now to avoid script errors if not configured
    if (kIsWeb) return;
    
    await MobileAds.instance.initialize();
    _loadInterstitialAd();
  }

  /// Load interstitial ad
  void _loadInterstitialAd() {
    if (kIsWeb) return;

    final adUnitId = defaultTargetPlatform == TargetPlatform.android
        ? AppConstants.adMobInterstitialAndroid
        : AppConstants.adMobInterstitialIOS;

    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isAdLoaded = true;
          
          // Set up callbacks
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              _isAdLoaded = false;
              _loadInterstitialAd(); // Preload next ad
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              _isAdLoaded = false;
              _loadInterstitialAd();
            },
          );
        },
        onAdFailedToLoad: (error) {
          print('Interstitial ad failed to load: $error');
          _isAdLoaded = false;
        },
      ),
    );
  }

  /// Show interstitial ad if appropriate
  Future<bool> showAdIfNeeded() async {
    _scenesSinceLastAd++;

    // Check if we should show an ad
    if (_scenesSinceLastAd < AppConstants.adFrequencyScenes) {
      return false;
    }

    if (!_isAdLoaded || _interstitialAd == null) {
      // Ad not ready, skip
      return false;
    }

    // Show the ad
    await _interstitialAd!.show();
    _scenesSinceLastAd = 0;
    return true;
  }

  /// Force show ad (for testing or specific scenes)
  Future<void> showAd() async {
    if (_isAdLoaded && _interstitialAd != null) {
      await _interstitialAd!.show();
      _scenesSinceLastAd = 0;
    }
  }

  /// Check if ad is loaded
  bool get isAdLoaded => _isAdLoaded;

  /// Dispose ad
  void dispose() {
    _interstitialAd?.dispose();
  }
}
