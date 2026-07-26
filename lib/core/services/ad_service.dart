import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AdService {
  static final AdService _instance = AdService._internal();
  factory AdService() => _instance;
  AdService._internal();

  // Standard Google AdMob Test Ad Unit IDs
  static const String androidBannerId = 'ca-app-pub-3940256099942544/6300978111';
  static const String iosBannerId = 'ca-app-pub-3940256099942544/2934735716';

  static const String androidInterstitialId = 'ca-app-pub-3940256099942544/1033173712';
  static const String iosInterstitialId = 'ca-app-pub-3940256099942544/4411468910';

  static const String androidRewardedId = 'ca-app-pub-3940256099942544/5224354917';
  static const String iosRewardedId = 'ca-app-pub-3940256099942544/1712485313';

  /// Displays a simulated fullscreen Interstitial Ad with Test Ad Unit IDs
  void showInterstitialAd(BuildContext context, VoidCallback onAdClosed) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.95),
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, animation, secondaryAnimation) {
        return _MockInterstitialAdOverlay(
          adUnitId: Theme.of(context).platform == TargetPlatform.iOS
              ? iosInterstitialId
              : androidInterstitialId,
          onAdClosed: () {
            Navigator.of(context).pop();
            onAdClosed();
          },
        );
      },
    );
  }

  /// Displays a simulated fullscreen Rewarded Ad with Test Ad Unit IDs
  void showRewardedAd(BuildContext context, Function(int coins) onRewardEarned) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.95),
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, animation, secondaryAnimation) {
        return _MockRewardedAdOverlay(
          adUnitId: Theme.of(context).platform == TargetPlatform.iOS
              ? iosRewardedId
              : androidRewardedId,
          onRewardEarned: (coins) {
            Navigator.of(context).pop();
            onRewardEarned(coins);
          },
        );
      },
    );
  }
}

class _MockInterstitialAdOverlay extends StatefulWidget {
  final String adUnitId;
  final VoidCallback onAdClosed;

  const _MockInterstitialAdOverlay({
    required this.adUnitId,
    required this.onAdClosed,
  });

  @override
  State<_MockInterstitialAdOverlay> createState() => _MockInterstitialAdOverlayState();
}

class _MockInterstitialAdOverlayState extends State<_MockInterstitialAdOverlay> {
  int _countdown = 3;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_countdown > 1) {
          _countdown--;
        } else {
          _timer?.cancel();
          _countdown = 0;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false, // Prevent physical back navigation
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Stack(
            children: [
              // Ad Mock Video Placeholder Content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white24, width: 2),
                      ),
                      child: const Icon(
                        Icons.smart_display_rounded,
                        color: AppColors.primary,
                        size: 72,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'TEST INTERSTITIAL AD',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ad Unit: ${widget.adUnitId}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 48),
                    const CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ],
                ),
              ),
              // Top Right Close/Countdown Trigger
              Positioned(
                top: 16,
                right: 16,
                child: AnimatedCrossFade(
                  firstChild: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Close in $_countdown...',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  secondChild: IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white, size: 32),
                    onPressed: widget.onAdClosed,
                  ),
                  crossFadeState: _countdown > 0
                      ? CrossFadeState.showFirst
                      : CrossFadeState.showSecond,
                  duration: const Duration(milliseconds: 250),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MockRewardedAdOverlay extends StatefulWidget {
  final String adUnitId;
  final Function(int coins) onRewardEarned;

  const _MockRewardedAdOverlay({
    required this.adUnitId,
    required this.onRewardEarned,
  });

  @override
  State<_MockRewardedAdOverlay> createState() => _MockRewardedAdOverlayState();
}

class _MockRewardedAdOverlayState extends State<_MockRewardedAdOverlay> {
  int _countdown = 5;
  Timer? _timer;
  bool _rewardGranted = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_countdown > 1) {
          _countdown--;
        } else {
          _timer?.cancel();
          _countdown = 0;
          _rewardGranted = true;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Stack(
            children: [
              // Ad Content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white24, width: 2),
                      ),
                      child: const Icon(
                        Icons.monetization_on_rounded,
                        color: AppColors.secondary,
                        size: 72,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'TEST REWARDED AD VIDEO',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Watch fully to earn +50 Coins!',
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ad Unit: ${widget.adUnitId}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 48),
                    if (!_rewardGranted)
                      const CircularProgressIndicator.adaptive(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      )
                    else
                      const Column(
                        children: [
                          Icon(Icons.check_circle_rounded, color: AppColors.success, size: 48),
                          SizedBox(height: 8),
                          Text(
                            'Reward Granted!',
                            style: TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          )
                        ],
                      ),
                  ],
                ),
              ),
              // Top Right Controls
              Positioned(
                top: 16,
                right: 16,
                child: AnimatedCrossFade(
                  firstChild: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Unlock in $_countdown...',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  secondChild: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
                      onPressed: () => widget.onRewardEarned(50),
                    ),
                  ),
                  crossFadeState: _countdown > 0
                      ? CrossFadeState.showFirst
                      : CrossFadeState.showSecond,
                  duration: const Duration(milliseconds: 250),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
