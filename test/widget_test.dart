import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/main.dart';
import 'package:amm_laboratorio_8/features/auth/login_screen.dart';

void main() {
  testWidgets('App starts with LoginScreen as home', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Enter'), findsOneWidget);
  });
}
