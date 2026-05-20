import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/features/faq/faq_screen.dart';

void main() {
  group('FaqScreen', () {
    testWidgets('renders AppBar with title "FAQ"', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: FaqScreen()),
      );

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('FAQ'), findsWidgets);
    });

    testWidgets('shows back button when pushed onto a navigator stack', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FaqScreen()),
              ),
              child: const Text('go'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(find.byType(FaqScreen), findsOneWidget);
      expect(find.byType(BackButton), findsOneWidget);
    });
  });
}
