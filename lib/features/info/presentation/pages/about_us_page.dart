import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_language.dart';


class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = context.watch<AppLanguage>().strings;

    return Scaffold(
      appBar: AppBar(
        title: Text(strings["about"]!),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text(
            strings["aboutContent"]!,
            style: const TextStyle(
              fontSize: 16,
              height: 1.6,
            ),
            textAlign: TextAlign.justify,
          ),
        ),
      ),
    );
  }
}