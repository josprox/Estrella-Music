import 'package:estrella_music/ui/widgets/animated_screen_transition.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final horizontal in [true, false]) {
    for (final reverse in [true, false]) {
      testWidgets(
          'Deslizamiento continuo horizontal=$horizontal inverso=$reverse',
          (tester) async {
        Widget tab(int index) => MaterialApp(
              theme: ThemeData.dark(),
              home: AnimatedScreenTransition(
                horizontalTransition: horizontal,
                resverse: reverse,
                child: SizedBox.expand(key: ValueKey(index)),
              ),
            );

        await tester.pumpWidget(tab(0));
        await tester.pumpAndSettle();
        final outgoing = find.byKey(const ValueKey(0));
        final incoming = find.byKey(const ValueKey(1));
        final bounds = tester.getRect(outgoing);
        await tester.pumpWidget(tab(1));
        await tester.pump(const Duration(milliseconds: 120));
        final a = tester.getRect(outgoing);
        final b = tester.getRect(incoming);
        expect(a, isNot(bounds));
        expect(b, isNot(bounds));
        if (horizontal) {
          expect(reverse ? a.right : a.left,
              closeTo(reverse ? b.left : b.right, 0.01));
        } else {
          expect(reverse ? a.bottom : a.top,
              closeTo(reverse ? b.top : b.bottom, 0.01));
        }
        await tester.pumpAndSettle();
        expect(outgoing, findsNothing);
        expect(tester.getRect(incoming), bounds);
      });
    }
  }
}
