import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_language.dart';
import '../../data/language_service.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  void _applyLanguage(BuildContext context, bool english) {
    final lang = context.read<AppLanguage>();

    if (english) {
      lang.setEnglish();
      LanguageService.saveLang(true);
    } else {
      lang.setBengali();
      LanguageService.saveLang(false);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguage>();

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.strings["selectLanguage"]!),
      ),
      body: Column(
        children: [
          RadioListTile<bool>(
            title: Text(lang.strings["english"]!),
            value: true,
            groupValue: lang.isEnglish,
            onChanged: (v) {
              if (v != null) {
                _applyLanguage(context, v);
              }
            },
          ),

          RadioListTile<bool>(
            title: Text(lang.strings["bengali"]!),
            value: false,
            groupValue: lang.isEnglish,
            onChanged: (v) {
              if (v != null) {
                _applyLanguage(context, v);
              }
            },
          ),
        ],
      ),
    );
  }
}