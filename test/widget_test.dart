// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_application_sorteos/main.dart';

void main() {
  testWidgets('muestra la pantalla principal del sorteo', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MyApp()),
    );

    expect(find.text('GRAN SORTEO'), findsOneWidget);
    expect(find.text('¿CÓMO PARTICIPAR?'), findsOneWidget);
    expect(find.text('Temporizador Aquí'), findsNothing);

    await tester.pump(const Duration(seconds: 1));
    expect(find.text('SORTEO EN'), findsOneWidget);
  });
}
