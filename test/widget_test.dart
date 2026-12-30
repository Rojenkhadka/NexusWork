import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nexuswork/main.dart';
import 'package:nexuswork/pages/dashboard_page.dart';
import 'package:nexuswork/pages/login_page.dart';

void main() {
  testWidgets('App shows onboarding after the splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NexusWorkApp());

    expect(find.text('NexusWork'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Find work that fits your skills'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('Find work that fits your skills'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('Dashboard navigation shows demo content in each section', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Recent projects'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
    expect(find.text('Projects picked for you'), findsOneWidget);
    expect(find.text('NPR 45,000'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.message_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Your conversations'), findsOneWidget);
    expect(find.text('Aarav Sharma'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Samir Karki'), findsOneWidget);
    expect(find.text('Profile strength'), findsOneWidget);
  });

  testWidgets('Login page does not show Google sign-in', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.text('Continue with Google'), findsNothing);
    expect(find.text('OR'), findsNothing);
  });
}
