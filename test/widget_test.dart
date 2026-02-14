import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:halal_invest_egx/app.dart';
import 'package:halal_invest_egx/screens/onboarding_screen.dart';

void main() {
  testWidgets('App boots to onboarding screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: HalalInvestApp(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.byType(OnboardingScreen), findsOneWidget);
  });
}
