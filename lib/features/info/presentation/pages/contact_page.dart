import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_language.dart';


class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppLanguage>().strings;

    return Scaffold(
      body: Center(
        child: Text(
          s["contact"]!,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}