import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/features/students/list_students_screen.dart';

void main() {
  group('ListStudentsScreen', () {
    testWidgets('renders AppBar with title "List Students"', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: ListStudentsScreen()),
      );

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('List Students'), findsWidgets);
    });

    testWidgets('shows back button when pushed onto a navigator stack', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ListStudentsScreen()),
              ),
              child: const Text('go'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(find.byType(ListStudentsScreen), findsOneWidget);
      expect(find.byType(BackButton), findsOneWidget);
    });
  });
}
