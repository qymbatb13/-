import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/home_page.dart';

void main() {
  testWidgets('user details update and age increments', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: HomePage())));

    expect(find.text('Имя: Mark'), findsOneWidget);
    expect(find.text('Возраст: 12'), findsOneWidget);

    await tester.tap(find.text('+1 год'));
    await tester.pump();
    expect(find.text('Возраст: 13'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Anna');
    await tester.enterText(find.byType(TextField).at(1), '20');
    await tester.tap(find.text('Сохранить'));
    await tester.pump();

    expect(find.text('Имя: Anna'), findsOneWidget);
    expect(find.text('Возраст: 20'), findsOneWidget);
  });
}
