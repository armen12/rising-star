import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:stablebridge/app/app.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('App renders without crashing', (tester) async {
    await tester.pumpWidget(const StableBridgeApp());
    await tester.pumpAndSettle();

    expect(find.text('StableBridge'), findsOneWidget);
  });
}
