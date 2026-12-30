import 'package:ai_academy/core/auth/app_auth_state.dart';
import 'package:ai_academy/core/auth/entra_user.dart';
import 'package:ai_academy/core/links/strongstart.dart';
import 'package:ai_academy/features/dashboard/dashboard_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// StrongStart shows to teens in the web version only. Run both ways:
///   flutter test test/strongstart_test.dart                    (store builds)
///   flutter test --platform chrome test/strongstart_test.dart  (web)
void main() {
  Future<int> count(WidgetTester tester, String email) async {
    AppAuthState.login(EntraUser(
        id: 'x', name: 'Test Learner', email: email, roles: const []));
    await tester.binding.setSurfaceSize(const Size(420, 2400));
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    await tester.pump();
    return find.textContaining('StrongStart').evaluate().length;
  }

  testWidgets('teens see StrongStart on the web only', (tester) async {
    expect(await count(tester, 'learner@teenskills.co.uk'), kIsWeb ? 1 : 0);
  });

  testWidgets('professional learners never see StrongStart', (tester) async {
    expect(await count(tester, 'learner@example.com'), 0);
  });

  testWidgets('the course card opens from the list and fits a phone',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
            body: SingleChildScrollView(child: StrongStartCourse()))));
    expect(find.text('StrongStart'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
