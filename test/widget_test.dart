import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rtw_app/app.dart';

void main() {
  testWidgets('login screen renders and navigates to sign-up', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const RtwApp());
    await tester.pumpAndSettle();
    expect(find.text('RTW'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);

    await tester.tap(find.textContaining('Create your account'));
    await tester.pumpAndSettle();
    expect(find.text('Step 1 of 2'), findsOneWidget);
  });
}
