import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stablebridge/core/widgets/sb_button.dart';

void main() {
  group('SBButton', () {
    testWidgets('displays label', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SBButton(label: 'Send', onPressed: () {}),
          ),
        ),
      );
      expect(find.text('Send'), findsOneWidget);
    });

    testWidgets('shows loading indicator when isLoading', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SBButton(label: 'Send', onPressed: () {}, isLoading: true),
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Send'), findsNothing);
    });

    testWidgets('calls onPressed when tapped', (tester) async {
      var pressed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SBButton(
              label: 'Send',
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Send'));
      expect(pressed, isTrue);
    });
  });
}
