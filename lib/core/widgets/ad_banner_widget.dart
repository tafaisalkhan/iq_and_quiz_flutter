import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/settings/presentation/providers/ad_provider.dart';
import '../config/app_config.dart';
import '../services/ad_service.dart';
import '../theme/app_colors.dart';

class AdBannerWidget extends ConsumerWidget {
  final bool isTopBanner;

  const AdBannerWidget({
    super.key,
    required this.isTopBanner,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Return empty if ads are disabled globally
    if (!AppConfig.enableAds) {
      return const SizedBox.shrink();
    }

    // Reactively listen to ad-free purchase state
    final adState = ref.watch(adProvider);
    if (adState.isAdFreePurchased) {
      return const SizedBox.shrink(); // Hide ads immediately if purchased
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final testAdId = Theme.of(context).platform == TargetPlatform.iOS
        ? AdService.iosBannerId
        : AdService.androidBannerId;

    return Container(
      width: double.infinity,
      height: 56, // Standard mobile banner height
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        border: Border(
          top: isTopBanner
              ? BorderSide.none
              : BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight, width: 1.5),
          bottom: isTopBanner
              ? BorderSide(color: isDark ? AppColors.borderDark : AppColors.borderLight, width: 1.5)
              : BorderSide.none,
        ),
      ),
      child: Stack(
        children: [
          // Ad visual content representation
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.ad_units_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Simulated Test Banner Ad (${isTopBanner ? "Top" : "Bottom"})',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                    Text(
                      'ID: $testAdId',
                      style: const TextStyle(
                        fontSize: 8,
                        fontFamily: 'monospace',
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // "Ad" badge top-left
          Positioned(
            left: 8,
            top: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 0.5),
              ),
              child: const Text(
                'Ad',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 7,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
