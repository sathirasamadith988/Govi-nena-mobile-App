import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:govinena/app.dart';

void main() {
  testWidgets('Govinena shell renders core tabs', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: GovinenaApp()));

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Voice Bot'), findsOneWidget);
    expect(find.text('Profit'), findsOneWidget);
    expect(find.text('Yield'), findsOneWidget);
  });
}
