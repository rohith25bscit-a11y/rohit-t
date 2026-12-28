import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plainora/app.dart';

void main() {
  testWidgets('PlainoraApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: PlainoraApp()));
    await tester.pumpAndSettle();
    expect(find.text('Plainora'), findsWidgets);
  });
}
