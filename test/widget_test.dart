import 'package:flutter_test/flutter_test.dart';
import 'package:game_deals/main.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const GameDealsApp());
    expect(find.text('Game Deals'), findsOneWidget);
  });
}
