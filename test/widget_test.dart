import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_app_ui/main.dart';
import 'package:travel_app_ui/widgets/destination_card.dart';

void main() {
  testWidgets('Explore screen renders and filters by search & category',
      (tester) async {
    await tester.pumpWidget(const TravelApp());

    expect(find.text('Discover places'), findsOneWidget);
    expect(find.text('Featured escapes'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Oaxaca');
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(DestinationCard),
        matching: find.text('Oaxaca'),
      ),
      findsOneWidget,
    );
    expect(find.text('1 places'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mountain'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(DestinationCard),
        matching: find.text('Queenstown'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('Navigating to detail screen and tapping Book Trip works',
      (tester) async {
    await tester.pumpWidget(const TravelApp());

    await tester.enterText(find.byType(TextField), 'Kyoto');
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DestinationCard).first);
    await tester.pumpAndSettle();

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Book Trip'), findsOneWidget);

    await tester.tap(find.text('Book Trip'));
    await tester.pumpAndSettle();

    expect(find.text('Inquiry sent for Kyoto!'), findsOneWidget);
  });
}
