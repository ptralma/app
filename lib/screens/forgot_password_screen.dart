import 'package:flutter/material.dart';
import '../widgets/ui.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const route = '/forgot';
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _mail = TextEditingController();

  @override
  void dispose() {
    _mail.dispose();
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
            Text('Olvidaste tu contraseña', style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            TextField(controller: _mail, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'Correo')),
            const SizedBox(height: 20),
            PrimaryButton(
              text: 'Enviar código',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Si el correo existe, se enviará un código.')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
