import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter/main.dart';

void main() {
  testWidgets('App loads and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const ConversionApp());
    expect(find.text('Unit Converter'), findsOneWidget);
  });
}
