import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:permisos_app/widgets/encabezado.dart';

void main() {
  testWidgets('El encabezado inicia en cero permisos activos', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Encabezado(activos: 0, total: 3),
        ),
      ),
    );

    expect(find.text('0/3'), findsOneWidget);
    expect(find.text('activos'), findsOneWidget);
  });
}
