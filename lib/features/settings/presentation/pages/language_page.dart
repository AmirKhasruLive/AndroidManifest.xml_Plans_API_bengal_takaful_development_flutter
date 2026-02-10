import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_language.dart';
import '../../data/language_service.dart';



class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguage>();

    return Scaffold(
      appBar: AppBar(title: Text(lang.strings["selectLanguage"]!)),
      body: Column(
        children: [
          RadioListTile(
            title: Text(lang.strings["english"]!),
            value: true,
            groupValue: lang.isEnglish,
            onChanged: (_) {
              lang.setEnglish();
              LanguageService.saveLang(true);
            },
          ),
          RadioListTile(
            title: Text(lang.strings["bengali"]!),
            value: false,
            groupValue: lang.isEnglish,
            onChanged: (_) {
              lang.setBengali();
              LanguageService.saveLang(false);
            },
          ),
        ],
      ),
    );
  }
}