import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interview_prep/features/splash/presentation/screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen rendering test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: SplashScreen(
            onToggleTheme: () {},
            isDarkMode: true,
          ),
        ),
      ),
    );

    // Verify title is rendered
    expect(find.text('Modular Base Template'), findsOneWidget);
    expect(find.text('Clean Architecture • Riverpod • Multi-Feature'), findsOneWidget);

    // Verify logo container icon is visible
    expect(find.byIcon(Icons.architecture_rounded), findsOneWidget);

    // Advance the test virtual clock to let the SplashScreen 2.8s transition Timer fire and clear.
    await tester.pump(const Duration(seconds: 3));
  });
}
