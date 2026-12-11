import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nexuswork/main.dart';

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
}
