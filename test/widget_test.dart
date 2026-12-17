import 'package:flutter_test/flutter_test.dart';
import 'package:kopikita_app/main.dart';

void main() {
  testWidgets('KopiKita home page renders', (WidgetTester tester) async {
    await tester.pumpWidget(const KopiKitaApp());
    expect(find.text('KopiKita'), findsOneWidget);
  });
}