import 'package:flutter/material.dart';
import '../widgets/ui.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  static const route = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mail = TextEditingController();
  final _pass = TextEditingController();

  @override
  void dispose() {
    _mail.dispose();
    _pass.dispose();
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
            Text('Ingresar', style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            TextField(controller: _mail, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'Correo')),
            const SizedBox(height: 12),
            TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(hintText: 'Contraseña')),
            const SizedBox(height: 20),
            PrimaryButton(
              text: 'Iniciar sesión',
              onPressed: () {
                Navigator.pushReplacementNamed(context, HomeScreen.route);
              },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('¿Aún no tienes cuenta?  '),
                InkWell(
                  onTap: () => Navigator.pushNamed(context, RegisterScreen.route),
                  child: const Text('Regístrate', style: TextStyle(decoration: TextDecoration.underline)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            Center(
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, ForgotPasswordScreen.route),
                child: const Text('¿Olvidaste tu contraseña?', style: TextStyle(decoration: TextDecoration.underline)),
              ),
            ),
            const SizedBox(height: 32),
            const Icon(Icons.self_improvement, size: 120, color: Colors.black26),
          ],
        ),
      ),
    );
  }
}
