import 'package:flutter/material.dart';
import 'package:amm_laboratorio_8/features/auth/login_screen.dart';
import 'package:amm_laboratorio_8/features/home/home_screen.dart';
import 'package:amm_laboratorio_8/features/profile/profile_screen.dart';
import 'package:amm_laboratorio_8/features/students/register_student_screen.dart';
import 'package:amm_laboratorio_8/features/students/list_students_screen.dart';
import 'package:amm_laboratorio_8/features/faq/faq_screen.dart';

class AppRouter {
  AppRouter._();

  static void toHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  static void toProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfileScreen()),
    );
  }

  static void toRegisterStudent(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterStudentScreen()),
    );
  }

  static void toListStudents(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ListStudentsScreen()),
    );
  }

  static void toFaq(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FaqScreen()),
    );
  }

  static void logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }
}
