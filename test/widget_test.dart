import 'package:flutter_test/flutter_test.dart';
import 'package:our_journey/main.dart';

void main() {
  testWidgets('Our Journey app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const OurJourneyApp());

    expect(find.text('Our Journey'), findsOneWidget);
    expect(find.text('Find a Companion'), findsOneWidget);
    expect(find.text('My Journey'), findsOneWidget);
    expect(find.text('Ask AI'), findsOneWidget);
  });
}