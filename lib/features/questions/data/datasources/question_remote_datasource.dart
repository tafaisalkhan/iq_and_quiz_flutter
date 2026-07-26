import '../../../../core/network/api_client.dart';
import '../models/question_model.dart';
import '../../domain/entities/question.dart';

abstract class QuestionRemoteDataSource {
  /// Fetches paginated questions from the API
  Future<List<QuestionModel>> getQuestions({
    required QuestionCategory category,
    required int page,
    required int limit,
  });

  /// Fetches a single question by id
  Future<QuestionModel> getQuestionById(String id);
}

class QuestionRemoteDataSourceImpl implements QuestionRemoteDataSource {
  final ApiClient apiClient;

  QuestionRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<QuestionModel>> getQuestions({
    required QuestionCategory category,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await apiClient.get(
        '/questions?category=${category.name}&page=$page&limit=$limit',
      );
      final List<dynamic> data = response['data'] as List<dynamic>;
      return data.map((json) => QuestionModel.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<QuestionModel> getQuestionById(String id) async {
    try {
      final response = await apiClient.get('/questions/$id');
      return QuestionModel.fromJson(response as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }
}
