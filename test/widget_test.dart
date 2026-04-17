import 'package:flutter_test/flutter_test.dart';
import 'package:cipher/main.dart';

void main() {
  testWidgets('Cipher App açılış testi', (WidgetTester tester) async {
    await tester.pumpWidget(const CipherApp());
    expect(find.text('CIPHER'), findsOneWidget);
  });
}
