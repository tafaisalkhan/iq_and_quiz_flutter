import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interview_prep/core/services/notification_service.dart';
import 'package:interview_prep/features/questions/domain/entities/question.dart';
import 'package:interview_prep/features/questions/presentation/widgets/question_card.dart';

void main() {
  const testQuestion = Question(
    id: 'test_widget_1',
    category: QuestionCategory.iq,
    title: 'Visual IQ Challenge',
    questionText: 'If a circle represents 5 and a triangle represents 10, what is two triangles and one circle?',
    options: ['15', '20', '25', '30'],
    correctOptionIndex: 2, // Index 2 -> '25'
    detailedExplanation: 'Two triangles (10 + 10) and one circle (5) equals 25.',
    difficulty: QuestionDifficulty.easy,
  );

  group('QuestionCard Component Tests', () {
    tearDown(() {
      NotificationService().dismiss();
    });

    testWidgets('should render difficulty tag, title, description and options',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: QuestionCard(question: testQuestion),
            ),
          ),
        ),
      );

      // Verify header components
      expect(find.text('Easy'), findsOneWidget);
      expect(find.text('IQ & Logical'), findsOneWidget);

      // Verify question content
      expect(find.text('Visual IQ Challenge'), findsOneWidget);
      expect(
        find.text('If a circle represents 5 and a triangle represents 10, what is two triangles and one circle?'),
        findsOneWidget,
      );

      // Verify multiple choice labels
      expect(find.text('A'), findsOneWidget);
      expect(find.text('B'), findsOneWidget);
      expect(find.text('C'), findsOneWidget);
      expect(find.text('D'), findsOneWidget);

      // Verify option texts
      expect(find.text('15'), findsOneWidget);
      expect(find.text('20'), findsOneWidget);
      expect(find.text('25'), findsOneWidget);
      expect(find.text('30'), findsOneWidget);

      // Verify explanation section is NOT visible initially
      expect(find.textContaining('Two triangles'), findsNothing);
    });

    testWidgets('should expand and show explanation when an option is selected',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: QuestionCard(question: testQuestion),
            ),
          ),
        ),
      );

      // Verify no explanation showing yet
      expect(find.textContaining('Two triangles'), findsNothing);

      // Tap on option '25'
      await tester.tap(find.text('25'));
      
      // Wait for layout expansions & AnimatedSize to conclude
      await tester.pumpAndSettle();

      // Verify that explanation section has been expanded and rendered
      expect(find.textContaining('Two triangles (10 + 10) and one circle'), findsOneWidget);
      
      // Verify Check icon is displayed
      expect(find.byIcon(Icons.check), findsOneWidget);

      // Dismiss the notification overlay to cancel its active timer before the test completes
      NotificationService().dismiss();
    });
  });
}
