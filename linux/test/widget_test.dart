import 'package:flutter_test/flutter_test.dart';
import 'package:w10/main.dart';

void main() {
  testWidgets('Expenses screen displays expenses',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ExpensesApp());

    expect(find.text('My Expenses'), findsOneWidget);
    expect(find.text('Flutter Course'), findsOneWidget);
    expect(find.text('Cinema'), findsOneWidget);
    expect(find.text('Salad'), findsOneWidget);
    expect(find.text('Guitar'), findsOneWidget);
  });
}