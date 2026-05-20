import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amm_laboratorio_8/app/router.dart';
import 'package:amm_laboratorio_8/features/auth/login_screen.dart';
import 'package:amm_laboratorio_8/features/home/home_screen.dart';
import 'package:amm_laboratorio_8/features/profile/profile_screen.dart';
import 'package:amm_laboratorio_8/features/students/register_student_screen.dart';
import 'package:amm_laboratorio_8/features/students/list_students_screen.dart';
import 'package:amm_laboratorio_8/features/faq/faq_screen.dart';

// A simple NavigatorObserver that records the last pushed/replaced route name or type.
class _TestObserver extends NavigatorObserver {
  Route<dynamic>? lastPushed;
  Route<dynamic>? lastReplaced;
  int removeUntilCount = 0;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    lastPushed = route;
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    lastReplaced = newRoute;
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    removeUntilCount++;
  }
}

Widget _appWithHome(Widget home, _TestObserver observer) {
  return MaterialApp(
    navigatorObservers: [observer],
    home: home,
  );
}

void main() {
  group('AppRouter.toHome', () {
    testWidgets('replaces current route with HomeScreen', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => AppRouter.toHome(context),
              child: const Text('go'),
            ),
          ),
          observer,
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(observer.lastReplaced, isNotNull);
    });

    testWidgets('HomeScreen is present after toHome — login is gone', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(const LoginScreen(), observer),
      );

      // LoginScreen renders its Enter button
      expect(find.text('Enter'), findsOneWidget);

      await tester.tap(find.text('Enter'));
      await tester.pumpAndSettle();

      // After navigation, HomeScreen is shown and LoginScreen is gone
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('Enter'), findsNothing);
    });
  });

  group('AppRouter.logout', () {
    testWidgets('navigates to LoginScreen and clears stack', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => AppRouter.logout(context),
              child: const Text('logout'),
            ),
          ),
          observer,
        ),
      );

      await tester.tap(find.text('logout'));
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('logout from HomeScreen shows LoginScreen with no back button', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(const HomeScreen(), observer),
      );

      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
      // Navigator stack is cleared — no back button in AppBar
      expect(find.byType(BackButton), findsNothing);
    });
  });

  group('AppRouter.toProfile', () {
    testWidgets('pushes ProfileScreen onto the stack', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => AppRouter.toProfile(context),
              child: const Text('profile'),
            ),
          ),
          observer,
        ),
      );

      await tester.tap(find.text('profile'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfileScreen), findsOneWidget);
      expect(observer.lastPushed, isNotNull);
    });
  });

  group('AppRouter.toRegisterStudent', () {
    testWidgets('pushes RegisterStudentScreen onto the stack', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => AppRouter.toRegisterStudent(context),
              child: const Text('register'),
            ),
          ),
          observer,
        ),
      );

      await tester.tap(find.text('register'));
      await tester.pumpAndSettle();

      expect(find.byType(RegisterStudentScreen), findsOneWidget);
    });
  });

  group('AppRouter.toListStudents', () {
    testWidgets('pushes ListStudentsScreen onto the stack', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => AppRouter.toListStudents(context),
              child: const Text('list'),
            ),
          ),
          observer,
        ),
      );

      await tester.tap(find.text('list'));
      await tester.pumpAndSettle();

      expect(find.byType(ListStudentsScreen), findsOneWidget);
    });
  });

  group('AppRouter.toFaq', () {
    testWidgets('pushes FaqScreen onto the stack', (tester) async {
      final observer = _TestObserver();

      await tester.pumpWidget(
        _appWithHome(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => AppRouter.toFaq(context),
              child: const Text('faq'),
            ),
          ),
          observer,
        ),
      );

      await tester.tap(find.text('faq'));
      await tester.pumpAndSettle();

      expect(find.byType(FaqScreen), findsOneWidget);
    });
  });
}
