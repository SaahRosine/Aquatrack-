import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('AquaTrack loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AquaTrackApp());
    expect(find.text('AquaTrack'), findsOneWidget);
  });
}