import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nudge/pages/home_page.dart';
import 'package:nudge/pages/login_page.dart';
import 'package:nudge/services/auth/demo_auth_service.dart';

void main() {
  setUp(() {
    DemoAuthService.signOut();
  });

  testWidgets('demo credentials sign in without Firebase', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.text('Demo access'), findsOneWidget);
    expect(find.text('Email: demo@chat.app'), findsOneWidget);
    expect(find.text('Password: chat123'), findsOneWidget);

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(DemoAuthService.currentUser.value, DemoAuthService.demoEmail);
  });

  testWidgets('invalid demo credentials are rejected', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.enterText(find.byType(TextField).at(1), 'incorrect');
    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(DemoAuthService.currentUser.value, isNull);
    expect(
      find.text('Use the demo email and password shown below.'),
      findsOneWidget,
    );
  });

  testWidgets('home shows sample chats and opens a local conversation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('Maya Chen'), findsOneWidget);
    expect(find.text('On my way, see you soon!'), findsOneWidget);

    await tester.tap(find.text('Maya Chen'));
    await tester.pumpAndSettle();

    expect(find.text('Want to grab coffee this weekend?'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'See you Saturday!');
    await tester.tap(find.byTooltip('Send message'));
    await tester.pump();

    expect(find.text('See you Saturday!'), findsOneWidget);
  });
}
