import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_card.dart';
import '../../../questions/domain/entities/question.dart';
import '../../../questions/presentation/screens/question_list_screen.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const DashboardScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Simple state to track completed challenges
  int _completedTopicsCount = 3;
  final int _totalTopicsCount = 10;

  void _triggerDailyChallengeNotification() {
    NotificationService().showNotification(
      context,
      title: '🎯 Daily Challenge Ready!',
      message: 'Solve 3 System Design questions to keep up your daily streak.',
      icon: Icons.flag_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SE Prep Master'),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle Dark/Light Mode',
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
            
            // Progress Bar Card
            _buildProgressCard(context),

            const SizedBox(height: 24),

            // Categories Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Prepare by Category',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            const SizedBox(height: 12),
            
            _buildCategoryList(context),

            const SizedBox(height: 24),

            // Interactive Practice Tools (Notification Test, etc.)
            _buildUtilitiesCard(context),
            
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
              'Software Engineer\nInterview Prep',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: Colors.white,
                    height: 1.15,
                    fontSize: 28,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Master computer science theory, logic puzzles, coding structures, and global scalable architectures.',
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

  Widget _buildProgressCard(BuildContext context) {
    final progress = _completedTopicsCount / _totalTopicsCount;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedCard(
      delay: const Duration(milliseconds: 100),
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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Prep Completion',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$_completedTopicsCount of $_totalTopicsCount challenges finished',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: GoogleFonts.outfit(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Custom linear progress indicator
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  Container(
                    height: 10,
                    width: double.infinity,
                    color: isDark ? AppColors.borderDark : AppColors.borderLight,
                  ),
                  FractionallySizedBox(
                    widthFactor: progress,
                    child: Container(
                      height: 10,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryList(BuildContext context) {
    return Column(
      children: [
        _buildCategoryCard(
          context: context,
          category: QuestionCategory.iq,
          title: 'IQ & Logical',
          description: 'Brain teasers, sequence predictions, scales, and crossing bridges.',
          icon: Icons.extension_rounded,
          color: AppColors.primary,
          delayIndex: 2,
        ),
        _buildCategoryCard(
          context: context,
          category: QuestionCategory.softwareFundamentals,
          title: 'Software Fundamentals',
          description: 'SOLID design, Composition vs Inheritance, OOP pillars, and design patterns.',
          icon: Icons.code_rounded,
          color: AppColors.secondary,
          delayIndex: 3,
        ),
        _buildCategoryCard(
          context: context,
          category: QuestionCategory.database,
          title: 'Database Internals',
          description: 'B-Trees, LSM-Trees, index optimization, ACID vs BASE, and NoSQL scale.',
          icon: Icons.storage_rounded,
          color: AppColors.warning,
          delayIndex: 4,
        ),
        _buildCategoryCard(
          context: context,
          category: QuestionCategory.backend,
          title: 'Backend Architecture',
          description: 'gRPC vs REST API, horizontal scaling, state vs stateless servers.',
          icon: Icons.dns_rounded,
          color: AppColors.error,
          delayIndex: 5,
        ),
        _buildCategoryCard(
          context: context,
          category: QuestionCategory.frontend,
          title: 'Frontend Engineering',
          description: 'Virtual DOM, Same-Origin Policy, CORS, browser rendering performance.',
          icon: Icons.web_rounded,
          color: AppColors.info,
          delayIndex: 6,
        ),
        _buildCategoryCard(
          context: context,
          category: QuestionCategory.systemDesign,
          title: 'System Design Scaling',
          description: 'CAP Theorem, consistent hashing, CDNs, rate limiters.',
          icon: Icons.cloud_queue_rounded,
          color: const Color(0xFF8B5CF6), // Purple Accent
          delayIndex: 7,
        ),
      ],
    );
  }

  Widget _buildCategoryCard({
    required BuildContext context,
    required QuestionCategory category,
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
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuestionListScreen(category: category),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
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
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.grey,
                  ),
                ],
              ),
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
                const Icon(Icons.rocket, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text(
                  'Prep Assistant Utilities',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Test the in-app push notification system (demonstrates custom Overlay animation mechanics).',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _triggerDailyChallengeNotification,
                    icon: const Icon(Icons.notifications_active_outlined, size: 18),
                    label: const Text('Send Alert'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        // Increment simulation
                        _completedTopicsCount =
                            (_completedTopicsCount >= _totalTopicsCount)
                                ? 0
                                : _completedTopicsCount + 1;
                      });
                      
                      NotificationService().showNotification(
                        context,
                        title: 'Streak Updated! 📈',
                        message: 'Completing tasks makes you interview-ready!',
                        icon: Icons.trending_up,
                      );
                    },
                    child: const Text('Mock Increment'),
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
