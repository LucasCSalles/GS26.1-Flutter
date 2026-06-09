import 'package:flutter_test/flutter_test.dart';
import 'package:viaorbit/main.dart';

void main() {
  testWidgets('ViaOrbit app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ViaOrbitApp());
    expect(find.byType(ViaOrbitApp), findsOneWidget);
  });
}
