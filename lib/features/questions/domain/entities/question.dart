enum QuestionCategory {
  iq,
  oop,
  systemDesign;

  String get displayName {
    switch (this) {
      case QuestionCategory.iq:
        return 'IQ & Logic';
      case QuestionCategory.oop:
        return 'Object-Oriented Programming';
      case QuestionCategory.systemDesign:
        return 'System Design';
    }
  }
}

enum QuestionDifficulty {
  easy,
  medium,
  hard;

  String get displayName {
    switch (this) {
      case QuestionDifficulty.easy:
        return 'Easy';
      case QuestionDifficulty.medium:
        return 'Medium';
      case QuestionDifficulty.hard:
        return 'Hard';
    }
  }
}

class Question {
  final String id;
  final QuestionCategory category;
  final String title;
  final String questionText;
  final List<String>? options; // Optional for multiple choice
  final int? correctOptionIndex; // Optional for multiple choice
  final String detailedExplanation;
  final String? codeSnippet; // Optional for OOP/coding questions
  final QuestionDifficulty difficulty;

  const Question({
    required this.id,
    required this.category,
    required this.title,
    required this.questionText,
    this.options,
    this.correctOptionIndex,
    required this.detailedExplanation,
    this.codeSnippet,
    required this.difficulty,
  });

  bool get isMultipleChoice => options != null && options!.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Question &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
