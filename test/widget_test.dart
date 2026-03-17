import 'package:flutter_test/flutter_test.dart';
import 'package:midsem_exam/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StudentTaskApp());
    
    // Verify that the login screen is showing welcome text
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
