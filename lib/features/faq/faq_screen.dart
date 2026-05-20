import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const _faqs = [
    {
      'q': '¿Cómo registro un nuevo alumno?',
      'a': 'Desde el menú principal, seleccioná "Registrar Alumno" y completá el formulario con los datos requeridos.',
    },
    {
      'q': '¿Cómo consulto la lista de alumnos?',
      'a': 'Desde el menú principal, seleccioná "Listar Alumnos" para ver todos los alumnos registrados.',
    },
    {
      'q': '¿Puedo editar el perfil del alumno?',
      'a': 'Actualmente la edición de perfiles está en desarrollo. Próximamente estará disponible.',
    },
    {
      'q': '¿Cómo cierro sesión?',
      'a': 'Desde el menú principal, seleccioná "Cerrar Sesión". Serás redirigido a la pantalla de login.',
    },
    {
      'q': '¿Qué hago si olvidé mi contraseña?',
      'a': 'Contactá al administrador del sistema para restablecer tu contraseña.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preguntas Frecuentes')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _faqs.length,
        itemBuilder: (context, index) {
          final faq = _faqs[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ExpansionTile(
              leading: const Icon(Icons.help_outline, color: Colors.blue),
              title: Text(faq['q']!, style: const TextStyle(fontWeight: FontWeight.w600)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(faq['a']!, style: const TextStyle(color: Colors.black87)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
