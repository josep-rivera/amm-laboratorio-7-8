import 'package:flutter/material.dart';

class ListStudentsScreen extends StatelessWidget {
  const ListStudentsScreen({super.key});

  static const _students = [
    {'name': 'Ana García', 'dni': '40123456', 'email': 'ana.garcia@mail.com'},
    {'name': 'Carlos López', 'dni': '39876543', 'email': 'carlos.lopez@mail.com'},
    {'name': 'María Fernández', 'dni': '41234567', 'email': 'maria.f@mail.com'},
    {'name': 'Lucas Martínez', 'dni': '38765432', 'email': 'lucas.m@mail.com'},
    {'name': 'Sofía Rodríguez', 'dni': '42345678', 'email': 'sofia.r@mail.com'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listar Alumnos')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _students.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final student = _students[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text('${index + 1}'),
            ),
            title: Text(student['name']!),
            subtitle: Text('DNI: ${student['dni']} · ${student['email']}'),
            trailing: const Icon(Icons.chevron_right),
          );
        },
      ),
    );
  }
}
