import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracking_app/main.dart';

void main() {

  testWidgets('App loads test', (WidgetTester tester) async {

    await tester.pumpWidget(MyApp());

    expect(find.text("Expense Tracker"), findsOneWidget);

  });
}