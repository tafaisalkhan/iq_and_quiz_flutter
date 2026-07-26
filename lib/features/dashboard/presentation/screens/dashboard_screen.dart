import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/services/ad_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_card.dart';
import '../../../settings/presentation/providers/ad_provider.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const DashboardScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _tapCount = 0;

  void _triggerNotificationAlert() {
    NotificationService().showNotification(
      context,
      title: 'Success Alert! ⚡',
      message: 'This slides down using custom Overlay and elastic physics.',
      icon: Icons.flash_on_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Template Core'),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle Theme',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Hero Banner
            _buildHeroHeader(context),
            
            const SizedBox(height: 24),
            
            // Capabilities Panel
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Template Core Modules',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            const SizedBox(height: 12),
            
            _buildCapabilitiesGrid(context),

            const SizedBox(height: 24),

            // Interactive Utilities Card
            _buildUtilitiesCard(context),
            
            const SizedBox(height: 24),

            // Interactive Ads Testing Card
            _buildAdsTestingCard(context),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primary.withOpacity(0.8),
            AppColors.secondary.withOpacity(0.8),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Base Application\nTemplate Boilerplate',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: Colors.white,
                    height: 1.15,
                    fontSize: 28,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'A production-ready foundation with Clean Architecture folders, modular Riverpod state controllers, and adaptive premium styling.',
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCapabilitiesGrid(BuildContext context) {
    return Column(
      children: [
        _buildModuleCard(
          context: context,
          title: 'Authentication & Session Control',
          description: 'Login layouts validating fields and linking mock or federated Firebase OAuth.',
          icon: Icons.lock_outline_rounded,
          color: AppColors.primary,
          delayIndex: 2,
        ),
        _buildModuleCard(
          context: context,
          title: 'Riverpod State Providers',
          description: 'Reactive data streams and dependencies decoupled from the widget lifecycles.',
          icon: Icons.bubble_chart_outlined,
          color: AppColors.secondary,
          delayIndex: 3,
        ),
        _buildModuleCard(
          context: context,
          title: 'Overlay Alerts & Transitions',
          description: 'In-app push banner notifications and entry animations utilizing cubic curve physics.',
          icon: Icons.notifications_active_outlined,
          color: AppColors.info,
          delayIndex: 4,
        ),
      ],
    );
  }

  Widget _buildModuleCard({
    required BuildContext context,
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required int delayIndex,
  }) {
    return AnimatedCard(
      delay: Duration(milliseconds: delayIndex * 100),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
        child: Card(
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUtilitiesCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedCard(
      delay: const Duration(milliseconds: 500),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? AppColors.borderDark.withOpacity(0.5)
                : AppColors.borderLight.withOpacity(0.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.rocket_launch_rounded, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text(
                  'Core Action Utilities',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Trigger a custom sliding notification to verify in-app popup banner behavior.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _triggerNotificationAlert,
                    icon: const Icon(Icons.bolt, size: 18),
                    label: const Text('Trigger Notification'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _tapCount++;
                      });
                      NotificationService().showNotification(
                        context,
                        title: 'Counter Updated! 📈',
                        message: 'Custom button clicked $_tapCount times.',
                        icon: Icons.trending_up_rounded,
                      );
                    },
                    child: Text('Taps: $_tapCount'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdsTestingCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final adState = ref.watch(adProvider);

    return AnimatedCard(
      delay: const Duration(milliseconds: 600),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? AppColors.borderDark.withOpacity(0.5)
                : AppColors.borderLight.withOpacity(0.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.ad_units_rounded, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  'Boilerplate Ads Testing',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Test full-screen Interstitial Ads and Rewarded Ads. Check reactive changes immediately when toggling Ad-Free in Settings.',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            if (adState.isAdFreePurchased)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.success.withOpacity(0.3)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.stars_rounded, color: AppColors.success, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Ads Disabled: Ad-Free Active! 🎉',
                      style: TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        AdService().showInterstitialAd(context, () {
                          NotificationService().showNotification(
                            context,
                            title: 'Interstitial Ad Closed! 📲',
                            message: 'Normal application flow resumed.',
                            icon: Icons.play_arrow_rounded,
                          );
                        });
                      },
                      icon: const Icon(Icons.fullscreen_rounded, size: 18),
                      label: const Text('Interstitial'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        AdService().showRewardedAd(context, (coins) {
                          ref.read(adProvider.notifier).rewardUser(coins);
                          NotificationService().showNotification(
                            context,
                            title: 'Reward Earned! 💰',
                            message: 'Successfully earned +$coins Coins.',
                            icon: Icons.monetization_on_rounded,
                          );
                        });
                      },
                      icon: const Icon(Icons.card_giftcard_rounded, size: 18),
                      label: const Text('Watch & Earn'),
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
