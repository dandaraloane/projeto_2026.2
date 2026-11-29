import 'package:flutter_test/flutter_test.dart';
import 'package:lumina/main.dart';

void main() {
  testWidgets('Lumina login screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const LuminaApp());

    expect(find.text('lumina'), findsOneWidget);
    expect(find.text('Organize sua jornada.'), findsOneWidget);
  });
}