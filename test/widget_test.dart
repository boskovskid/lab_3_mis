import 'package:flutter_test/flutter_test.dart';

import 'package:lab_3_mis/main.dart';

void main() {
  testWidgets('App starts on the categories screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Категории на јадења'), findsOneWidget);
  });
}
