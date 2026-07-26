import 'dart:async';
import '../../../../core/network/api_client.dart';
import '../models/question_model.dart';
import '../../domain/entities/question.dart';
import 'mock_questions.dart';

abstract class QuestionRemoteDataSource {
  /// Fetches paginated questions from the API or local mock fallback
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
      // 1. In a production app, we would make a real network request:
      // final response = await apiClient.get('/questions?category=${category.name}&page=$page&limit=$limit');
      // final List<dynamic> data = response['data'];
      // return data.map((json) => QuestionModel.fromJson(json)).toList();

      // For demonstration and training purposes, we simulate the network request:
      return await _simulateNetworkCall(category, page, limit);
    } catch (e) {
      // Fallback in case of server exception or no internet
      return await _simulateNetworkCall(category, page, limit);
    }
  }

  @override
  Future<QuestionModel> getQuestionById(String id) async {
    try {
      // Production path:
      // final response = await apiClient.get('/questions/$id');
      // return QuestionModel.fromJson(response);

      // Simulated path:
      await Future.delayed(const Duration(milliseconds: 800));
      final raw = rawMockQuestions.firstWhere(
        (q) => q['id'] == id,
        orElse: () => throw Exception('Question not found'),
      );
      return QuestionModel.fromJson(raw);
    } catch (e) {
      rethrow;
    }
  }

  /// Simulates a paginated API request with network latency
  Future<List<QuestionModel>> _simulateNetworkCall(
    QuestionCategory category,
    int page,
    int limit,
  ) async {
    // Simulate network delay (1.5 seconds)
    await Future.delayed(const Duration(milliseconds: 1500));

    // Filter questions by category
    final categoryQuestions = rawMockQuestions
        .where((q) => q['category'] == category.name)
        .toList();

    // Calculate pagination offsets
    final startIndex = (page - 1) * limit;
    if (startIndex >= categoryQuestions.length) {
      return []; // No more data to load
    }

    final endIndex = (startIndex + limit) > categoryQuestions.length
        ? categoryQuestions.length
        : (startIndex + limit);

    final paginatedRaw = categoryQuestions.sublist(startIndex, endIndex);

    return paginatedRaw.map((json) => QuestionModel.fromJson(json)).toList();
  }
}
