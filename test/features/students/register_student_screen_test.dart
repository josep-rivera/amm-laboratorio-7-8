import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/features/students/register_student_screen.dart';

void main() {
  group('RegisterStudentScreen', () {
    testWidgets('renders AppBar with title "Register Student"', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: RegisterStudentScreen()),
      );

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Register Student'), findsWidgets);
    });

    testWidgets('shows back button when pushed onto a navigator stack', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterStudentScreen()),
              ),
              child: const Text('go'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(find.byType(RegisterStudentScreen), findsOneWidget);
      expect(find.byType(BackButton), findsOneWidget);
    });
  });
}
