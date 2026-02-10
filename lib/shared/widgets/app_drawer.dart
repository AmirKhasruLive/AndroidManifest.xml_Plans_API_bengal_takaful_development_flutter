import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_language.dart';
import '../../features/auth/data/auth_service.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/info/presentation/pages/about_us_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';



class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  Widget _item(
      BuildContext context, {
        required IconData icon,
        required String title,
        VoidCallback? onTap,
      })  {
    return ListTile(
      leading: Icon(icon, color: Colors.green.shade900),
      title: Text(title),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.watch<AppLanguage>().strings;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              alignment: Alignment.center,
              child: Text(
                strings["appName"]!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(),

            _item(
              context,
              icon: Icons.person,
              title: strings["profile"]!,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                );
              },
            ),

            _item(
              context,
              icon: Icons.info_outline,
              title: strings["about"]!,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutUsPage()),
                );
              },
            ),

            _item(context,
                icon: Icons.grid_view, title: strings["plans"]!),

            _item(context,
                icon: Icons.calculate,
                title: strings["premiumCalculator"]!),

            _item(context,
                icon: Icons.system_update,
                title: strings["updateApp"]!),

            _item(context,
                icon: Icons.feedback,
                title: strings["feedback"]!),

            const Spacer(),

            FutureBuilder<bool>(
              future: AuthService.isLoggedIn(),
              builder: (context, snap) {
                final loggedIn = snap.data ?? false;

                return _item(
                  context,
                  icon: loggedIn ? Icons.logout : Icons.login,
                  title:
                  loggedIn ? strings["logout"]! : strings["login"]!,
                  onTap: () async {
                    Navigator.pop(context);
                    if (loggedIn) {
                      await AuthService.logout();
                    }
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LoginPage()),
                          (_) =>false,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}