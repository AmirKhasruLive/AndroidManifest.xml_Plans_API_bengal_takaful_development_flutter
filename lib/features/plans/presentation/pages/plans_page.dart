import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_language.dart';


class PlansPage extends StatelessWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppLanguage>().strings;

    return Scaffold(
      body: Center(
        child: Text(
          s["plans"]!,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}