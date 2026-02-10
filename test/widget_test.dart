import 'package:bengal_insurance_login/core/utils/app_language.dart';
import 'package:bengal_insurance_login/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:bengal_insurance_login/main.dart';

void main() {
  testWidgets('Shows LoginPage when logged out',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          ChangeNotifierProvider(
            create: (_) => AppLanguage(),
            child: const MyApp(isLoggedIn: false),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.byType(LoginPage), findsOneWidget);
        expect(find.text('Login'), findsOneWidget);
      });
}