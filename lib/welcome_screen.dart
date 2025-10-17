/* welcome_screen.dart (Pantalla de bienvenida) */
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'main.dart'; // para usar AppColors

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo degradado con colores institucionales
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.teal, AppColors.orange],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(6.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 6.h),
                // Icono institucional (placeholder)
                CircleAvatar(
                  radius: 12.w,
                  backgroundColor: AppColors.white.withOpacity(0.15),
                  child: Icon(Icons.school, size: 16.w, color: Colors.white),
                ),
                SizedBox(height: 3.h),
                Text(
                  'Bienvenido',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Tu campus en tu bolsillo.\nConsulta tu programa y materias fácilmente.',
                  style: TextStyle(fontSize: 12.sp, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                // Botones principales
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    // Navega al login
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                    icon: const Icon(Icons.login),
                    label: Text(
                      'Iniciar sesión',
                      style: TextStyle(fontSize: 11.sp),
                    ),
                  ),
                ),
                SizedBox(height: 1.5.h),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    // Navega al registro
                    onPressed: () => Navigator.pushNamed(context, '/register'),
                    icon: const Icon(Icons.person_add),
                    label: Text(
                      'Registrarse',
                      style: TextStyle(fontSize: 11.sp, color: Colors.white),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white70),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
