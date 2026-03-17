import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_padel_play/main.dart';

void main() {
  testWidgets('App should render setup page', (WidgetTester tester) async {
    await tester.pumpWidget(const PadelPlayApp());
    expect(find.text('Nuevo Partido'), findsOneWidget);
  });
}
