import '../entities/question.dart';

abstract class QuestionRepository {
  /// Fetches a paginated list of questions for a specific category.
  /// Used to implement lazy loading data.
  Future<List<Question>> getQuestions({
    required QuestionCategory category,
    required int page,
    required int limit,
  });

  /// Fetches a single question by its unique identifier.
  Future<Question> getQuestionById(String id);
}
