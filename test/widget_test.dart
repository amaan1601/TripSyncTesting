import 'package:flutter_test/flutter_test.dart';
import 'package:studioprojects/main.dart';

void main() {
  testWidgets('TripSync app loads splash screen test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TripSyncApp());

    // Verify that TripSync branding is rendered on splash screen.
    expect(find.textContaining('Trip'), findsWidgets);
  });
}
