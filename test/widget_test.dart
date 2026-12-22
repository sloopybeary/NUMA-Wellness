import 'package:flutter_test/flutter_test.dart';
import 'package:numa/main.dart';

void main() {
  testWidgets('Numa app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const NumaApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Verify splash screen shows app name
    expect(find.text('Numa'), findsOneWidget);
    expect(find.text("A New Aura for Your Mind"), findsOneWidget);

    // Let splash timer complete to avoid pending Timer assertion at teardown.
    await tester.pump(const Duration(milliseconds: 2500));
  });
}
