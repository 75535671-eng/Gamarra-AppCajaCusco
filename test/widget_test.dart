import 'package:flutter_test/flutter_test.dart';

import 'package:caja_cusco/main.dart';

void main() {
  testWidgets('Login muestra branding e ingreso', (WidgetTester tester) async {
    await tester.pumpWidget(const CajaCuscoApp());
    await tester.pump();

    expect(find.text('Ingresar'), findsOneWidget);
    expect(find.text('Banca móvil'), findsOneWidget);
  });
}
