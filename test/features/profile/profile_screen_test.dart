import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/features/profile/profile_screen.dart';

void main() {
  group('ProfileScreen', () {
    testWidgets('renders AppBar with title "Profile"', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: ProfileScreen()),
      );

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Profile'), findsWidgets);
    });

    testWidgets('shows back button when pushed onto a navigator stack', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              ),
              child: const Text('go'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfileScreen), findsOneWidget);
      expect(find.byType(BackButton), findsOneWidget);
    });
  });
}
