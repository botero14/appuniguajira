/* students_screen.dart (Pantalla de estudiantes después del login) */
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Datos estáticos de ejemplo (programa + materias)
    const programa = 'Ingeniería de Sistemas';
    const materias = <String>[
      'Programación Avanzada',
      'Bases de Datos',
      'Redes de Computadores',
      'Ingeniería de Software',
      'Cálculo Multivariable',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis estudios'),
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/welcome',
              (route) => false,
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tarjeta del programa matriculado
            Card(
              elevation: 0,
              color: cs.secondaryContainer,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: cs.secondary,
                  child: const Icon(Icons.school, color: Colors.white),
                ),
                title: const Text('Programa matriculado'),
                subtitle: Text(
                  programa,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: 2.h),

            Text(
              'Materias matriculadas',
              style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 1.h),

            // Lista de materias con íconos
            Expanded(
              child: ListView.separated(
                itemCount: materias.length,
                separatorBuilder: (_, __) => const Divider(height: 0),
                itemBuilder: (_, i) {
                  final m = materias[i];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: cs.tertiaryContainer,
                      child: const Icon(Icons.menu_book_outlined),
                    ),
                    title: Text(m),
                    subtitle: const Text('Créditos: 3 • Aula: Virtual'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {}, // futuro detalle de materia
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
