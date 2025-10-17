/* main.dart (rutas + tema institucional + Sizer) */
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import 'welcome_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'students_screen.dart';

void main() => runApp(const Root());

class AppColors {
  // Colores institucionales
  static const Color orange = Color(0xFFF5A536);
  static const Color teal = Color(0xFF21B2B7);
  static const Color red = Color(0xFFE55C4F);
  static const Color white = Colors.white;
}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      // Sizer envuelve a MaterialApp para tener medidas reactivas (w/h/sp)
      builder: (context, orientation, deviceType) {
        final seed = AppColors.teal; // base del esquema
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'App Prueba Uniguajira',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: seed).copyWith(
              primary: AppColors.teal,
              secondary: AppColors.orange,
              tertiary: AppColors.red,
              onPrimary: Colors.white,
            ),
            // Tipografía por defecto (Roboto) — clara y legible
            textTheme: Typography.blackMountainView.apply(
              bodyColor: Colors.black87,
              displayColor: Colors.black87,
            ),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Color(0xFFF7F7F7),
            ),
            appBarTheme: const AppBarTheme(centerTitle: true),
          ),
          initialRoute: '/welcome',
          routes: {
            '/welcome': (_) => const WelcomeScreen(),
            '/login': (_) => const LoginScreen(),
            '/register': (_) => const RegisterScreen(),
            '/students': (_) => const StudentsScreen(),
          },
        );
      },
    );
  }
}
