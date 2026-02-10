import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_page.dart';
import '../../../plans/presentation/pages/plans_page.dart';
import '../../../info/presentation/pages/contact_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../../../../core/utils/app_language.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int index = 0;

  final List<Widget> pages = const [
    HomePage(),
    PlansPage(),
    ContactPage(),
    SettingsPage(),
  ];
  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguage>().strings;

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        backgroundColor: const Color(0xFF0B4F2F),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => index = i),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: lang["home"]!,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.policy),
            label: lang["plans"]!,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.call),
            label: lang["contact"]!,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: lang["profile"]!,
          ),
        ],
      ),
    );
  }
}