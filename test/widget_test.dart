import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lab07/main.dart';

import 'capture.dart';

void main() {
  testWidgets('Зміна каналів оновлює RGB та HEX', (t) async {
    await mount(t, const PaletteApp());
    expect(find.text('#247AB8'), findsOneWidget);
    void change(int i, int v) =>
        t.widget<Slider>(find.byType(Slider).at(i)).onChanged!(v.toDouble());
    change(0, 148);
    change(1, 63);
    change(2, 197);
    await t.pumpAndSettle();
    expect(find.text('#943FC5'), findsOneWidget);
    await snap(t, '07a');
    for (int i = 0; i < 3; i++) {
      change(i, 0);
    }
    await t.pumpAndSettle();
    expect(find.text('#000000'), findsOneWidget);
    for (int i = 0; i < 3; i++) {
      change(i, 255);
    }
    await t.pumpAndSettle();
    expect(find.text('#FFFFFF'), findsOneWidget);
    await snap(t, '07b');
  });
}
