import 'package:flutter/material.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/question.dart';

class QuestionCard extends StatefulWidget {
  final Question question;

  const QuestionCard({super.key, required this.question});

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  int? _selectedOptionIndex;
  bool _isAnswered = false;
  bool _revealExplanation = false;

  void _handleOptionTap(int index) {
    if (_isAnswered) return; // Prevent multiple answers

    setState(() {
      _selectedOptionIndex = index;
      _isAnswered = true;
      _revealExplanation = true;
    });

    final isCorrect = index == widget.question.correctOptionIndex;
    
    if (isCorrect) {
      NotificationService().showNotification(
        context,
        title: 'Correct Answer! 🎉',
        message: 'Excellent job. You have mastered this logic point.',
        icon: Icons.check_circle_outline,
      );
    } else {
      NotificationService().showNotification(
        context,
        title: 'Incorrect Answer 💡',
        message: 'Review the detailed explanation below to learn the concept.',
        icon: Icons.lightbulb_outline,
      );
    }
  }

  Color _getOptionBorderColor(int index, bool isDark) {
    if (!_isAnswered) {
      return _selectedOptionIndex == index
          ? AppColors.primary
          : (isDark ? AppColors.borderDark : AppColors.borderLight);
    }
    
    if (index == widget.question.correctOptionIndex) {
      return AppColors.success;
    }
    if (_selectedOptionIndex == index) {
      return AppColors.error;
    }
    
    return isDark ? AppColors.borderDark : AppColors.borderLight;
  }

  Color _getOptionBgColor(int index, bool isDark) {
    if (!_isAnswered) {
      return Colors.transparent;
    }
    
    if (index == widget.question.correctOptionIndex) {
      return AppColors.success.withOpacity(0.1);
    }
    if (_selectedOptionIndex == index) {
      return AppColors.error.withOpacity(0.1);
    }
    
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row (Difficulty & Category Tag)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDifficultyChip(widget.question.difficulty),
                Text(
                  widget.question.category.displayName,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Title
            Text(
              widget.question.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            // Body text
            Text(
              widget.question.questionText,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            
            // Code snippet (if any)
            if (widget.question.codeSnippet != null) ...[
              const SizedBox(height: 12),
              _buildCodeSnippet(widget.question.codeSnippet!),
            ],
            
            const SizedBox(height: 16),

            // Multiple choice options
            if (widget.question.isMultipleChoice)
              Column(
                children: List.generate(
                  widget.question.options!.length,
                  (index) {
                    final optionText = widget.question.options![index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: () => _handleOptionTap(index),
                        borderRadius: BorderRadius.circular(10),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: _getOptionBgColor(index, isDark),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _getOptionBorderColor(index, isDark),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: _getOptionBorderColor(index, isDark),
                                    width: 1.5,
                                  ),
                                ),
                                child: Text(
                                  String.fromCharCode(65 + index), // A, B, C, D
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: _getOptionBorderColor(index, isDark),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  optionText,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: isDark
                                            ? AppColors.textPrimaryDark
                                            : AppColors.textPrimaryLight,
                                        fontWeight: _selectedOptionIndex == index
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                ),
                              ),
                              if (_isAnswered && index == widget.question.correctOptionIndex)
                                const Icon(Icons.check, color: AppColors.success)
                              else if (_isAnswered && _selectedOptionIndex == index)
                                const Icon(Icons.close, color: AppColors.error)
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              )
            else
              // For descriptive/system design questions, just show a "Reveal Solution" button
              if (!_revealExplanation)
                Center(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _revealExplanation = true;
                      });
                    },
                    icon: const Icon(Icons.psychology),
                    label: const Text('Reveal Explanation'),
                  ),
                ),

            // Animated expansion section for detailed explanation
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: _revealExplanation
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Divider(height: 24),
                        Row(
                          children: [
                            const Icon(Icons.lightbulb, color: AppColors.warning, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Explanation',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.warning,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.question.detailedExplanation,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                height: 1.5,
                              ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDifficultyChip(QuestionDifficulty difficulty) {
    Color color;
    switch (difficulty) {
      case QuestionDifficulty.easy:
        color = AppColors.success;
        break;
      case QuestionDifficulty.medium:
        color = AppColors.warning;
        break;
      case QuestionDifficulty.hard:
        color = AppColors.error;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Text(
        difficulty.displayName,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCodeSnippet(String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E), // Custom code editor theme background
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Text(
          code,
          style: const TextStyle(
            fontFamily: 'monospace',
            color: Color(0xFFC9D1D9), // GitHub light gray code color
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
