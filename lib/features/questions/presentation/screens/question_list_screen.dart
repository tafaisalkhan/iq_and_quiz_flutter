import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/animated_card.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../domain/entities/question.dart';
import '../providers/question_provider.dart';
import '../widgets/lazy_loaded_component.dart';
import '../widgets/question_card.dart';

class QuestionListScreen extends ConsumerStatefulWidget {
  final QuestionCategory category;

  const QuestionListScreen({super.key, required this.category});

  @override
  ConsumerState<QuestionListScreen> createState() => _QuestionListScreenState();
}

class _QuestionListScreenState extends ConsumerState<QuestionListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _loadCheatsheet = false;

  @override
  void initState() {
    super.initState();
    // Fetch the first page of questions immediately after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(questionListProvider.notifier).fetchQuestions(widget.category);
    });

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // If we have scrolled 80% down the page, fetch the next set of questions
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(questionListProvider.notifier).fetchQuestions(widget.category);
    }
  }

  @override
  Widget build(BuildContext context) {
    final stateMap = ref.watch(questionListProvider);
    final state = stateMap[widget.category]!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category.displayName} prep'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(questionListProvider.notifier).refresh(widget.category);
              setState(() {
                _loadCheatsheet = false; // Reset cheatsheet demo
              });
            },
          ),
        ],
      ),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(QuestionListState state) {
    // 1. Initial Loading State
    if (state.isLoading && state.questions.isEmpty) {
      return ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) => const ShimmerCardPlaceholder(),
      );
    }

    // 2. Error State (Initial Fetch failed)
    if (state.errorMessage != null && state.questions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Oops, something went wrong!',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                state.errorMessage!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => ref
                    .read(questionListProvider.notifier)
                    .fetchQuestions(widget.category),
                child: const Text('Try Again'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. Empty State
    if (state.questions.isEmpty) {
      return const Center(
        child: Text('No questions available in this category.'),
      );
    }

    // 4. Content List (with infinite scroll and lazy component demo)
    return ListView.builder(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      // Add extra item for loading indicator/cheatsheet demo at the bottom
      itemCount: state.questions.length + 1,
      itemBuilder: (context, index) {
        // If we are at the end of the list
        if (index == state.questions.length) {
          return _buildListFooter(state);
        }

        final question = state.questions[index];
        return AnimatedCard(
          delay: Duration(milliseconds: index * 100),
          child: QuestionCard(question: question),
        );
      },
    );
  }

  Widget _buildListFooter(QuestionListState state) {
    return Column(
      children: [
        // Show loading spinner for pagination
        if (state.isLoadingMore)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24.0),
            child: Center(
              child: CircularProgressIndicator.adaptive(),
            ),
          ),

        // Show max indicator
        if (state.hasReachedMax) ...[
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24.0),
            child: Center(
              child: Text(
                '🎉 You have caught up with all questions in this section!',
                style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey),
              ),
            ),
          ),
          const Divider(),
          _buildLazyComponentDemo(),
        ],
        const SizedBox(height: 40),
      ],
    );
  }

  /// Showcase for Lazy Loading Components / Deferred loading concept
  Widget _buildLazyComponentDemo() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.04),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.rocket_launch, color: Colors.amber),
                  const SizedBox(width: 8),
                  Text(
                    'Component Lazy Loading Demo',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'In large apps, we split heavy widgets or complex libraries so they only compile/load when explicitly clicked, saving memory.',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 16),
              if (!_loadCheatsheet)
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _loadCheatsheet = true;
                    });
                  },
                  child: const Text('Load Heavy Resources Cheatsheet'),
                )
              else
                LazyLoadedComponent(
                  loadFuture: () async {
                    // Simulate loading a heavy compilation package (like a markdown highlight solver)
                    await Future.delayed(const Duration(milliseconds: 1200));
                  },
                  builder: (context) {
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.black26
                            : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.withOpacity(0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '📝 Quick Prep Cheatsheet loaded dynamically!',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          _buildCheatSheetItem('IQ', 'Draw grids to solve table arrangement logic.'),
                          _buildCheatSheetItem('OOP', 'Composition is better because inheritance breaks encapsulation (Fragile Base Class problem).'),
                          _buildCheatSheetItem('Sys Design', 'Understand database indexes (B-Trees vs LSM-Trees) & partition schemes.'),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheatSheetItem(String topic, String note) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.bodyMedium,
          children: [
            TextSpan(
              text: '• $topic: ',
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
            ),
            TextSpan(text: note),
          ],
        ),
      ),
    );
  }
}
