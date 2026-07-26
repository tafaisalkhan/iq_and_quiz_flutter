import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:interview_prep/features/questions/domain/entities/question.dart';
import 'package:interview_prep/features/questions/domain/repositories/question_repository.dart';
import 'package:interview_prep/features/questions/presentation/providers/question_provider.dart';

// Mock definition for the repository
class MockQuestionRepository extends Mock implements QuestionRepository {}

void main() {
  late MockQuestionRepository mockRepository;
  late ProviderContainer container;

  setUp(() {
    mockRepository = MockQuestionRepository();
    // Set up ProviderContainer overrides to mock the repository implementation
    container = ProviderContainer(
      overrides: [
        questionRepositoryProvider.overrideWithValue(mockRepository),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('QuestionListNotifier Unit Tests (using ProviderContainer Map State)', () {
    test('initial state should be empty and idle', () {
      final stateMap = container.read(questionListProvider);
      final state = stateMap[QuestionCategory.softwareFundamentals]!;
      expect(state.questions, isEmpty);
      expect(state.isLoading, isFalse);
      expect(state.isLoadingMore, isFalse);
      expect(state.currentPage, 1);
      expect(state.hasReachedMax, isFalse);
      expect(state.errorMessage, isNull);
    });

    test('fetchQuestions handles success and updates page count & list', () async {
      const mockQuestionsList = [
        Question(
          id: 'test_1',
          category: QuestionCategory.softwareFundamentals,
          title: 'OOP Test Title',
          questionText: 'Which is a principle of OOP?',
          options: ['Inheritance', 'Functional programming'],
          correctOptionIndex: 0,
          detailedExplanation: 'Inheritance is one of the pillars of OOP.',
          difficulty: QuestionDifficulty.easy,
        ),
      ];

      // Stub getQuestions to return our list
      when(() => mockRepository.getQuestions(
            category: QuestionCategory.softwareFundamentals,
            page: 1,
            limit: any(named: 'limit'),
          )).thenAnswer((_) async => mockQuestionsList);

      // Trigger the notifier fetch via container
      final fetchFuture = container
          .read(questionListProvider.notifier)
          .fetchQuestions(QuestionCategory.softwareFundamentals);

      // Verify that it went into loading state immediately
      final stateMapBefore = container.read(questionListProvider);
      expect(stateMapBefore[QuestionCategory.softwareFundamentals]!.isLoading, isTrue);

      await fetchFuture;

      final stateMapAfter = container.read(questionListProvider);
      final finalState = stateMapAfter[QuestionCategory.softwareFundamentals]!;

      // Verify completion state
      expect(finalState.isLoading, isFalse);
      expect(finalState.isLoadingMore, isFalse);
      expect(finalState.questions, equals(mockQuestionsList));
      expect(finalState.currentPage, 2);
      expect(finalState.hasReachedMax, isTrue);
    });

    test('fetchQuestions handles exceptions and logs error messages', () async {
      // Stub getQuestions to throw an exception
      when(() => mockRepository.getQuestions(
            category: QuestionCategory.softwareFundamentals,
            page: 1,
            limit: any(named: 'limit'),
          )).thenThrow(Exception('API Connection Refused'));

      await container
          .read(questionListProvider.notifier)
          .fetchQuestions(QuestionCategory.softwareFundamentals);

      final stateMap = container.read(questionListProvider);
      final finalState = stateMap[QuestionCategory.softwareFundamentals]!;

      // Verify error states
      expect(finalState.isLoading, isFalse);
      expect(finalState.questions, isEmpty);
      expect(finalState.errorMessage, contains('API Connection Refused'));
    });
  });
}
