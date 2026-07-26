import '../../domain/entities/question.dart';

class QuestionModel extends Question {
  const QuestionModel({
    required super.id,
    required super.category,
    required super.title,
    required super.questionText,
    super.options,
    super.correctOptionIndex,
    required super.detailedExplanation,
    super.codeSnippet,
    required super.difficulty,
  });

  /// Factory constructor to parse JSON data into QuestionModel
  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] as String,
      category: QuestionCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => QuestionCategory.iq,
      ),
      title: json['title'] as String,
      questionText: json['questionText'] as String,
      options: (json['options'] as List<dynamic>?)
          ?.map((item) => item as String)
          .toList(),
      correctOptionIndex: json['correctOptionIndex'] as int?,
      detailedExplanation: json['detailedExplanation'] as String,
      codeSnippet: json['codeSnippet'] as String?,
      difficulty: QuestionDifficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => QuestionDifficulty.medium,
      ),
    );
  }

  /// Convert QuestionModel to JSON format
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category.name,
      'title': title,
      'questionText': questionText,
      'options': options,
      'correctOptionIndex': correctOptionIndex,
      'detailedExplanation': detailedExplanation,
      'codeSnippet': codeSnippet,
      'difficulty': difficulty.name,
    };
  }
}
