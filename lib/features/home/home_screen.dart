import 'package:flutter/material.dart';
import 'package:amm_laboratorio_8/app/router.dart';
import 'package:amm_laboratorio_8/features/home/home_menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<HomeMenuItem> _buildMenuItems(BuildContext context) {
    return [
      HomeMenuItem(
        label: 'Profile',
        icon: Icons.person,
        onTap: () => AppRouter.toProfile(context),
      ),
      HomeMenuItem(
        label: 'Register Student',
        icon: Icons.person_add,
        onTap: () => AppRouter.toRegisterStudent(context),
      ),
      HomeMenuItem(
        label: 'List Students',
        icon: Icons.list,
        onTap: () => AppRouter.toListStudents(context),
      ),
      HomeMenuItem(
        label: 'FAQ',
        icon: Icons.help_outline,
        onTap: () => AppRouter.toFaq(context),
      ),
      HomeMenuItem(
        label: 'Logout',
        icon: Icons.logout,
        onTap: () => AppRouter.logout(context),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final items = _buildMenuItems(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: Icon(item.icon),
            title: Text(item.label),
            onTap: item.onTap,
          );
        },
      ),
    );
  }
}
