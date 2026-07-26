import '../../domain/entities/question.dart';
import '../../domain/repositories/question_repository.dart';
import '../datasources/question_remote_datasource.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  final QuestionRemoteDataSource remoteDataSource;

  QuestionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Question>> getQuestions({
    required QuestionCategory category,
    required int page,
    required int limit,
  }) async {
    // Simply delegate the retrieval to the datasource
    // Note: If you want to add caching (local offline storage/SQLite/Hive),
    // you would fetch from the remote datasource, save to local datasource,
    // and fallback to local if the remote call fails.
    return await remoteDataSource.getQuestions(
      category: category,
      page: page,
      limit: limit,
    );
  }

  @override
  Future<Question> getQuestionById(String id) async {
    return await remoteDataSource.getQuestionById(id);
  }
}
