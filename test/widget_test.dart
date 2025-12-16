import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:muscle_mart/app.dart';

void main() {
  testWidgets('MuscleMartApp launches', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MuscleMartApp(),
      ),
    );

    // Let GoRouter + Riverpod settle
    await tester.pumpAndSettle();

    // We only check that the app builds successfully
    expect(find.text('Muscle Mart'), findsWidgets);
  });
}
