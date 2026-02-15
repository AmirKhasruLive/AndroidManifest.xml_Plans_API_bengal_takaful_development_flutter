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
      }) {
    final iconColor = Colors.green.shade900;

    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title),
      onTap: onTap,
      dense: true,
      visualDensity: const VisualDensity(vertical: -1),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.watch<AppLanguage>().strings;

    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 20,
              ),
              alignment: Alignment.centerLeft,
              child: Text(
                strings["appName"]!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Divider(height: 1),

            _item(
              context,
              icon: Icons.person,
              title: strings["profile"]!,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SettingsPage(),
                  ),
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
                  MaterialPageRoute(
                    builder: (_) => const AboutUsPage(),
                  ),
                );
              },
            ),

            _item(
              context,
              icon: Icons.grid_view,
              title: strings["plans"]!,
              onTap: () => Navigator.pop(context),
            ),

            _item(
              context,
              icon: Icons.calculate,
              title: strings["premiumCalculator"]!,
              onTap: () => Navigator.pop(context),
            ),

            _item(
              context,
              icon: Icons.system_update,
              title: strings["updateApp"]!,
              onTap: () => Navigator.pop(context),
            ),

            _item(
              context,
              icon: Icons.feedback,
              title: strings["feedback"]!,
              onTap: () => Navigator.pop(context),
            ),

            const Spacer(),
            const Divider(height: 1),

            FutureBuilder<bool>(
              future: AuthService.isLoggedIn(),
              builder: (context, snap) {
                final loggedIn = snap.data ?? false;

                return _item(
                  context,
                  icon: loggedIn ? Icons.logout : Icons.login,
                  title: loggedIn
                      ? strings["logout"]!
                      : strings["login"]!,
                  onTap: () async {
                    Navigator.pop(context);

                    if (loggedIn) {
                      await AuthService.logout();
                    }

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(),
                      ),
                          (_) => false,
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}