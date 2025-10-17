/* login_screen.dart (Pantalla de login) */
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controladores simples para demo (sin autenticación real)
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Iniciar sesión'),
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(5.w),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Icon(Icons.lock_outline, size: 18.w, color: cs.primary),
                SizedBox(height: 2.h),
                Text(
                  'Accede a tu cuenta',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3.h),

                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Correo institucional',
                    prefixIcon: Icon(Icons.email),
                  ),
                  // Validación mínima para demo
                  validator: (v) => (v == null || !v.contains('@'))
                      ? 'Correo inválido'
                      : null,
                ),
                SizedBox(height: 2.h),

                TextFormField(
                  controller: _passCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Contraseña',
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (v) => (v == null || v.length < 4)
                      ? 'Mínimo 4 caracteres'
                      : null,
                ),
                SizedBox(height: 1.h),

                // Recordarme (ejemplo de switch)
                SwitchListTile(
                  value: true,
                  onChanged: (_) {},
                  title: const Text('Recordarme'),
                  contentPadding: EdgeInsets.zero,
                ),
                SizedBox(height: 2.h),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    // Navega a estudiantes si el form es válido
                    // (No hay auth real, solo navegación de demo)
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        Navigator.pushReplacementNamed(context, '/students');
                      }
                    },
                    child: Text(
                      'Iniciar sesión',
                      style: TextStyle(fontSize: 15.sp),
                    ),
                  ),
                ),
                SizedBox(height: 1.5.h),

                TextButton.icon(
                  // Ir a Registro
                  onPressed: () => Navigator.pushNamed(context, '/register'),
                  icon: const Icon(Icons.person_add_alt),
                  label: const Text('¿No tienes cuenta? Regístrate'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
