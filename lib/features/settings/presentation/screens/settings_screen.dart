import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_card.dart';
import '../../../../core/widgets/app_drawer.dart';
import '../../../../core/widgets/custom_page_route.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import '../providers/ad_provider.dart';

class SettingsScreen extends ConsumerWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const SettingsScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  void _handleLogout(BuildContext context, WidgetRef ref) async {
    await ref.read(authProvider.notifier).logout();
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        CustomPageRoute(
          child: LoginScreen(
            onToggleTheme: onToggleTheme,
            isDarkMode: isDarkMode,
          ),
        ),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final adState = ref.watch(adProvider);
    final isDark = isDarkMode;

    return Scaffold(
      drawer: AppDrawer(
        onToggleTheme: onToggleTheme,
        isDarkMode: isDarkMode,
      ),
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (authState.isAuthenticated) ...[
              _buildUserProfile(context, authState),
              const SizedBox(height: 24),
            ],

            _buildSectionHeader(context, 'Customization & Purchases'),
            _buildSettingsItem(
              icon: isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              iconColor: AppColors.primary,
              title: 'Dark Mode Theme',
              subtitle: 'Toggle dark interface rendering mode',
              trailing: Switch.adaptive(
                value: isDark,
                onChanged: (_) => onToggleTheme(),
              ),
            ),
            const SizedBox(height: 8),
            _buildSettingsItem(
              icon: Icons.no_photography_rounded,
              iconColor: AppColors.error,
              title: 'Ad-Free Experience',
              subtitle: 'Disable all banner, interstitial, and rewarded ads',
              trailing: Switch.adaptive(
                value: adState.isAdFreePurchased,
                onChanged: (val) {
                  ref.read(adProvider.notifier).purchaseAdFree(val);
                },
              ),
            ),
            const SizedBox(height: 8),
            _buildSettingsItem(
              icon: Icons.monetization_on_rounded,
              iconColor: AppColors.warning,
              title: 'Rewarded Coins Balance',
              subtitle: 'Earned by watching mock rewarded ads',
              trailing: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Text(
                  '${adState.userCoins} Coins',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.warning,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            _buildSectionHeader(context, 'Base Template Configuration'),
            _buildTemplateConfigCard(context),
            const SizedBox(height: 32),

            if (authState.isAuthenticated)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: AnimatedCard(
                  delay: const Duration(milliseconds: 300),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _handleLogout(context, ref),
                      icon: const Icon(Icons.logout_rounded),
                      label: const Text('Sign Out Account'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.error, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfile(BuildContext context, AuthState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedCard(
      delay: const Duration(milliseconds: 100),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.primary.withOpacity(0.15),
              backgroundImage: state.photoUrl != null ? NetworkImage(state.photoUrl!) : null,
              child: state.photoUrl == null
                  ? Text(
                      (state.displayName ?? 'U')[0].toUpperCase(),
                      style: GoogleFonts.outfit(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.displayName ?? 'User Profile',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    state.email ?? 'No email configured',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 12.0),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
              color: AppColors.primary,
            ),
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTemplateConfigCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedCard(
      delay: const Duration(milliseconds: 200),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        child: Column(
          children: [
            _buildFlagRow('Authentication System required', AppConfig.enableLogin),
            const Divider(height: 24),
            _buildFlagRow('Social OAuth Sign-ins enabled', AppConfig.enableSocialLogin),
            const Divider(height: 24),
            _buildFlagRow('Firebase Auth Integration', AppConfig.enableFirebaseDynamicAuth),
            const Divider(height: 24),
            _buildFlagRow('Firebase Database Integration', AppConfig.enableFirebaseDatabase),
          ],
        ),
      ),
    );
  }

  Widget _buildFlagRow(String title, bool val) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
        Row(
          children: [
            Icon(
              val ? Icons.check_circle_rounded : Icons.cancel_rounded,
              color: val ? AppColors.success : AppColors.error,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              val ? 'Active' : 'Disabled',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: val ? AppColors.success : AppColors.error,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
