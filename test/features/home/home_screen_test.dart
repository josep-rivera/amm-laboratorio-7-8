import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/features/home/home_screen.dart';
import 'package:amm_laboratorio_8/features/profile/profile_screen.dart';
import 'package:amm_laboratorio_8/features/students/register_student_screen.dart';
import 'package:amm_laboratorio_8/features/students/list_students_screen.dart';
import 'package:amm_laboratorio_8/features/faq/faq_screen.dart';
import 'package:amm_laboratorio_8/features/auth/login_screen.dart';

void main() {
  group('HomeScreen', () {
    testWidgets('renders exactly 5 menu items', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomeScreen()),
      );

      expect(find.byType(ListTile), findsNWidgets(5));
    });

    testWidgets('renders the 5 expected labels', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomeScreen()),
      );

      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Register Student'), findsOneWidget);
      expect(find.text('List Students'), findsOneWidget);
      expect(find.text('FAQ'), findsOneWidget);
      expect(find.text('Logout'), findsOneWidget);
    });

    testWidgets('tapping Profile navigates to ProfileScreen', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomeScreen()),
      );

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfileScreen), findsOneWidget);
    });

    testWidgets('tapping Register Student navigates to RegisterStudentScreen', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomeScreen()),
      );

      await tester.tap(find.text('Register Student'));
      await tester.pumpAndSettle();

      expect(find.byType(RegisterStudentScreen), findsOneWidget);
    });

    testWidgets('tapping List Students navigates to ListStudentsScreen', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomeScreen()),
      );

      await tester.tap(find.text('List Students'));
      await tester.pumpAndSettle();

      expect(find.byType(ListStudentsScreen), findsOneWidget);
    });

    testWidgets('tapping FAQ navigates to FaqScreen', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomeScreen()),
      );

      await tester.tap(find.text('FAQ'));
      await tester.pumpAndSettle();

      expect(find.byType(FaqScreen), findsOneWidget);
    });

    testWidgets('tapping Logout navigates to LoginScreen and clears stack', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: HomeScreen()),
      );

      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
      // Stack is cleared — no back button
      expect(find.byType(BackButton), findsNothing);
    });
  });
}
