import 'package:flutter_test/flutter_test.dart';
import 'package:ecotrack/main.dart';

void main() {
  testWidgets('EcoTrack app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const EcoTrackApp());

    expect(find.text('Dashboard'), findsOneWidget);
  });
}