
import 'package:flutter_test/flutter_test.dart';
import 'package:farm_plus/main.dart';

void main() {
  testWidgets('FARM++ application test', (WidgetTester tester) async {
    await tester.pumpWidget(const FarmApp());

    expect(find.byType(FarmApp), findsOneWidget);
  });
}