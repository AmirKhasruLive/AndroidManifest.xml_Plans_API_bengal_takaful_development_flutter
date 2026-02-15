import 'package:bengal_takaful_development_flutter/core/utils/app_language.dart';
import 'package:bengal_takaful_development_flutter/features/auth/data/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  void _register() async {
    final s = context.read<AppLanguage>().strings;

    final ok = await AuthService.register(
      userCtrl.text.trim(),
      passCtrl.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? s["registerSuccess"]! : s["userExists"]!,
        ),
      ),
    );

    if (ok) Navigator.pop(context);
  }

  @override
  void dispose() {
    userCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppLanguage>().strings;

    return Scaffold(
      appBar: AppBar(title: Text(s["register"]!)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: userCtrl,
              decoration: InputDecoration(
                labelText: s["username"],
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: s["password"],
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _register,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: Text(s["register"]!),
            ),
          ],
        ),
      ),
    );
  }
}