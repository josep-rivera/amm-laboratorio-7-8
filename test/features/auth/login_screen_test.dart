import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/features/auth/login_screen.dart';
import 'package:amm_laboratorio_8/features/home/home_screen.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('renders an Enter button', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LoginScreen()),
      );

      expect(find.text('Enter'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('tapping Enter button navigates to HomeScreen', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LoginScreen()),
      );

      await tester.tap(find.text('Enter'));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('accepts tap with no text input — empty input is accepted', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LoginScreen()),
      );

      // No text entered — button tap should still navigate
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });
}
