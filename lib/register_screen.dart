/* register_screen.dart (Pantalla de registro con varios tipos de inputs) */
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controladores solo para demo
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  final _userCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();
  final _edadCtrl = TextEditingController();
  final _cedulaCtrl = TextEditingController();

  // Campos de selección
  String? _ciudad;
  String _tipoCedula = 'CC'; // CC, TI, CE…
  bool _aceptaTyC = false;

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    _userCtrl.dispose();
    _correoCtrl.dispose();
    _edadCtrl.dispose();
    _cedulaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro'),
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
                Icon(Icons.person, size: 16.w, color: cs.secondary),
                SizedBox(height: 2.h),

                // Nombre y Apellido (dos columnas en pantallas anchas)
                LayoutBuilder(
                  // Comentario: usamos LayoutBuilder para decidir si ponemos
                  // los campos en Row (pantalla ancha) o Column (angosta)
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth > 500;
                    final children = [
                      Expanded(
                        child: TextFormField(
                          controller: _nombreCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Nombre',
                            prefixIcon: Icon(Icons.badge),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Requerido'
                              : null,
                        ),
                      ),
                      SizedBox(
                        width: isWide ? 2.w : 0,
                        height: isWide ? 0 : 2.h,
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: _apellidoCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Apellido',
                            prefixIcon: Icon(Icons.badge_outlined),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Requerido'
                              : null,
                        ),
                      ),
                    ];
                    return isWide
                        ? Row(children: children)
                        : Column(children: children);
                  },
                ),
                SizedBox(height: 2.h),

                TextFormField(
                  controller: _userCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    prefixIcon: Icon(Icons.alternate_email),
                  ),
                  validator: (v) => (v == null || v.length < 3)
                      ? 'Mínimo 3 caracteres'
                      : null,
                ),
                SizedBox(height: 2.h),

                TextFormField(
                  controller: _correoCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Correo',
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (v) => (v == null || !v.contains('@'))
                      ? 'Correo inválido'
                      : null,
                ),
                SizedBox(height: 2.h),

                TextFormField(
                  controller: _edadCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Edad',
                    prefixIcon: Icon(Icons.cake_outlined),
                  ),
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    return (n == null || n < 14) ? 'Edad no válida' : null;
                  },
                ),
                SizedBox(height: 2.h),

                // Ciudad (Dropdown)
                DropdownButtonFormField<String>(
                  value: _ciudad,
                  decoration: const InputDecoration(
                    labelText: 'Ciudad',
                    prefixIcon: Icon(Icons.location_city),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Riohacha',
                      child: Text('Riohacha'),
                    ),
                    DropdownMenuItem(value: 'Fonseca', child: Text('Fonseca')),
                    DropdownMenuItem(value: 'Cali', child: Text('Cali')),
                    DropdownMenuItem(value: 'Maicao', child: Text('Maicao')),
                    DropdownMenuItem(
                      value: 'Villanueva',
                      child: Text('Villanueva'),
                    ),
                  ],
                  onChanged: (v) => setState(() => _ciudad = v),
                  validator: (v) => v == null ? 'Selecciona una ciudad' : null,
                ),
                SizedBox(height: 2.h),

                // Tipo de cédula (Segmented: CC / TI / CE)
                // Comentario: SegmentedButton (Material 3) para selección discreta
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'CC', label: Text('CC')),
                    ButtonSegment(value: 'TI', label: Text('TI')),
                    ButtonSegment(value: 'CE', label: Text('CE')),
                  ],
                  selected: {_tipoCedula},
                  onSelectionChanged: (set) =>
                      setState(() => _tipoCedula = set.first),
                ),
                SizedBox(height: 2.h),

                TextFormField(
                  controller: _cedulaCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Número de $_tipoCedula',
                    prefixIcon: const Icon(Icons.credit_card),
                  ),
                  validator: (v) =>
                      (v == null || v.length < 5) ? 'Número inválido' : null,
                ),
                SizedBox(height: 1.h),

                CheckboxListTile(
                  value: _aceptaTyC,
                  onChanged: (v) => setState(() => _aceptaTyC = v ?? false),
                  title: const Text('Acepto Términos y Condiciones'),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
                SizedBox(height: 2.h),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    // Requisito: al presionar "Registrarse", volver a la pantalla de Login
                    // Comentario: si venimos desde Login, pop vuelve; si no, pushReplacement
                    onPressed: () {
                      if (!(_formKey.currentState?.validate() ?? false) ||
                          !_aceptaTyC) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Completa el formulario y acepta T&C',
                            ),
                          ),
                        );
                        return;
                      }
                      if (Navigator.canPop(context)) {
                        Navigator.pop(
                          context,
                        ); // vuelve a Login si vino de allí
                      } else {
                        Navigator.pushReplacementNamed(context, '/login');
                      }
                    },
                    icon: const Icon(Icons.person_add),
                    label: Text(
                      'Registrarse',
                      style: TextStyle(fontSize: 12.sp),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
