import 'package:ecl_exam_prep/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('EclApp builds', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: EclApp()));
    await tester.pump();
    expect(find.byType(EclApp), findsOneWidget);
  });
}
