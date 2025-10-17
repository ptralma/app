import 'package:flutter/material.dart';
import '../widgets/ui.dart';

class RegisterScreen extends StatefulWidget {
  static const route = '/register';
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nombre = TextEditingController();
  final _apellido = TextEditingController();
  final _altura = TextEditingController();
  final _peso = TextEditingController();
  final _fecha = TextEditingController();
  final _telefono = TextEditingController();
  final _correo = TextEditingController();
  final _pass = TextEditingController();

  @override
  void dispose() {
    _nombre.dispose(); _apellido.dispose(); _altura.dispose(); _peso.dispose();
    _fecha.dispose(); _telefono.dispose(); _correo.dispose(); _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            const BackButtonTop(),
            const SizedBox(height: 8),
            Text('Registro', style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 18),
            TextField(controller: _nombre, decoration: const InputDecoration(hintText: 'Nombre')),
            const SizedBox(height: 10),
            TextField(controller: _apellido, decoration: const InputDecoration(hintText: 'Apellido')),
            const SizedBox(height: 10),
            TextField(controller: _altura, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Altura')),
            const SizedBox(height: 10),
            TextField(controller: _peso, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Peso')),
            const SizedBox(height: 10),
            TextField(controller: _fecha, decoration: const InputDecoration(hintText: 'Fecha de nacimiento')),
            const SizedBox(height: 10),
            TextField(controller: _telefono, keyboardType: TextInputType.phone, decoration: const InputDecoration(hintText: 'Teléfono')),
            const SizedBox(height: 10),
            TextField(controller: _correo, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'Correo')),
            const SizedBox(height: 10),
            TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(hintText: 'Contraseña')),
            const SizedBox(height: 18),
            PrimaryButton(
              text: 'Registrarse',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
