import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/question_remote_datasource.dart';
import '../../data/repositories/question_repository_impl.dart';
import '../../domain/repositories/question_repository.dart';
import '../../domain/entities/question.dart';

// State definition for the Question List page
class QuestionListState {
  final List<Question> questions;
  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;
  final int currentPage;
  final bool hasReachedMax;

  const QuestionListState({
    required this.questions,
    required this.isLoading,
    required this.isLoadingMore,
    this.errorMessage,
    required this.currentPage,
    required this.hasReachedMax,
  });

  factory QuestionListState.initial() {
    return const QuestionListState(
      questions: [],
      isLoading: false,
      isLoadingMore: false,
      errorMessage: null,
      currentPage: 1,
      hasReachedMax: false,
    );
  }

  QuestionListState copyWith({
    List<Question>? questions,
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
    int? currentPage,
    bool? hasReachedMax,
  }) {
    return QuestionListState(
      questions: questions ?? this.questions,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage, // Can pass null to clear error
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

// Dependency Injection Providers
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final questionDataSourceProvider = Provider<QuestionRemoteDataSource>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return QuestionRemoteDataSourceImpl(apiClient: apiClient);
});

final questionRepositoryProvider = Provider<QuestionRepository>((ref) {
  final dataSource = ref.watch(questionDataSourceProvider);
  return QuestionRepositoryImpl(remoteDataSource: dataSource);
});

// Map-based Notifier Provider
final questionListProvider = NotifierProvider<
    QuestionListNotifier, Map<QuestionCategory, QuestionListState>>(
  QuestionListNotifier.new,
);

class QuestionListNotifier extends Notifier<Map<QuestionCategory, QuestionListState>> {
  static const int _limit = 4; // Fetch size per page to demonstrate lazy loading

  @override
  Map<QuestionCategory, QuestionListState> build() {
    return {
      QuestionCategory.iq: QuestionListState.initial(),
      QuestionCategory.softwareFundamentals: QuestionListState.initial(),
      QuestionCategory.database: QuestionListState.initial(),
      QuestionCategory.backend: QuestionListState.initial(),
      QuestionCategory.frontend: QuestionListState.initial(),
      QuestionCategory.systemDesign: QuestionListState.initial(),
    };
  }

  /// Fetches the next page of questions for a specific category
  Future<void> fetchQuestions(QuestionCategory category) async {
    final currentCategoryState = state[category]!;
    
    // Return early if currently loading or reached the end
    if (currentCategoryState.isLoading || 
        currentCategoryState.isLoadingMore || 
        currentCategoryState.hasReachedMax) return;

    // Set correct loading status depending on current list size
    if (currentCategoryState.questions.isEmpty) {
      _updateCategoryState(
        category,
        currentCategoryState.copyWith(isLoading: true, errorMessage: null),
      );
    } else {
      _updateCategoryState(
        category,
        currentCategoryState.copyWith(isLoadingMore: true, errorMessage: null),
      );
    }

    try {
      final repository = ref.read(questionRepositoryProvider);
      final fetchedList = await repository.getQuestions(
        category: category,
        page: state[category]!.currentPage,
        limit: _limit,
      );

      final hasReachedMax = fetchedList.length < _limit;
      final updatedState = state[category]!;
      
      _updateCategoryState(
        category,
        updatedState.copyWith(
          questions: [...updatedState.questions, ...fetchedList],
          isLoading: false,
          isLoadingMore: false,
          currentPage: updatedState.currentPage + 1,
          hasReachedMax: hasReachedMax,
        ),
      );
    } catch (e) {
      final updatedState = state[category]!;
      _updateCategoryState(
        category,
        updatedState.copyWith(
          isLoading: false,
          isLoadingMore: false,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  /// Resets and refreshes questions for a specific category
  Future<void> refresh(QuestionCategory category) async {
    _updateCategoryState(category, QuestionListState.initial());
    await fetchQuestions(category);
  }

  void _updateCategoryState(
    QuestionCategory category,
    QuestionListState newCategoryState,
  ) {
    state = {
      ...state,
      category: newCategoryState,
    };
  }
}
