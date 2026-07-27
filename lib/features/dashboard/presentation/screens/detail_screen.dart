import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_card.dart';

class DetailScreen extends StatelessWidget {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const DetailScreen({
    super.key,
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Module Details'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Animated Header Card
            Center(
              child: Column(
                children: [
                  Hero(
                    tag: 'module-icon-$id',
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.12),
                        shape: BoxShape.circle,
                        border: Border.all(color: color.withOpacity(0.3), width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Icon(
                        icon,
                        color: color,
                        size: 64,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Hero(
                    tag: 'module-title-$id',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : AppColors.textPrimaryLight,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      height: 1.45,
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Performance & Diagnostics Details Card
            _buildSectionHeader(context, 'Diagnostic Telemetry'),
            const SizedBox(height: 12),
            AnimatedCard(
              delay: const Duration(milliseconds: 150),
              child: Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      _buildTelemetryRow('Operational Status', 'Healthy', AppColors.success),
                      const Divider(height: 24),
                      _buildTelemetryRow('Memory Allocation', '2.4 MB', isDark ? Colors.white70 : Colors.black87),
                      const Divider(height: 24),
                      _buildTelemetryRow('Thread Pool Allocation', 'Background Executor #3', isDark ? Colors.white70 : Colors.black87),
                      const Divider(height: 24),
                      _buildTelemetryRow('Framework Latency', '0.04 ms', AppColors.success),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Interactive Options Card
            _buildSectionHeader(context, 'Configuration Actions'),
            const SizedBox(height: 12),
            AnimatedCard(
              delay: const Duration(milliseconds: 250),
              child: Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Simulate custom development modifications on this modular template screen.',
                        style: TextStyle(fontSize: 13),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Simulation: Configured $title Module properties.'),
                                duration: const Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          icon: const Icon(Icons.settings_suggest_rounded),
                          label: const Text('Modify Configuration'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String label) {
    return Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
            color: AppColors.primary,
          ),
    );
  }

  Widget _buildTelemetryRow(String title, String val, Color valColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
        Text(
          val,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: valColor,
          ),
        ),
      ],
    );
  }
}
