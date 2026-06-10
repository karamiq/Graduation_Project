import 'package:flutter_test/flutter_test.dart';

import 'package:mobile_app_transmitter/app.dart';

void main() {
  testWidgets('App loads gesture remote', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Gesture remote'), findsOneWidget);

    // Advance clock so in-flight MQTT socket timers from initState can complete.
    await tester.pump(const Duration(seconds: 5));
  });
}
