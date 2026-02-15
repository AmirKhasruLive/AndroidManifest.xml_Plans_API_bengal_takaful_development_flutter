import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../../ profile/presentation/widgets/profile_avatar.dart';
import '../../../../core/utils/app_language.dart';
import '../../../auth/data/auth_service.dart';
import '../../../auth/presentation/pages/login_page.dart';
import 'language_page.dart';


class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String username = "";

  @override
  void initState() {
    super.initState();
    AuthService.getLoggedInUser().then((u) {
      setState(() => username = u ?? "");
    });
  }

  void _logout() async {
    await AuthService.logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
          (_) => false,
    );
  }

  Widget _tile(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.red.shade50,
        child: Icon(icon, color: Colors.redAccent),
      ),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.watch<AppLanguage>().strings;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(strings["settings"]!),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        children: [
          Column(
            children: [
              const ProfileAvatar(),
              const SizedBox(height: 12),
              Text(
                username,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          _tile(Icons.person, strings["personal"]!),
          _tile(Icons.lock, strings["privacy"]!),
          _tile(Icons.support_agent, strings["support"]!),
          _tile(
            Icons.language,
            strings["language"]!,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LanguagePage()),
              );
            },
          ),

          const SizedBox(height: 40),

          Center(
            child: ElevatedButton(
              onPressed: _logout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(200, 48),
              ),
              child: Text(
                strings["logout"]!,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}