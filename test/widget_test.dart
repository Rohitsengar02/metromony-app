import 'package:flutter_test/flutter_test.dart';
import 'package:metromony_app/main.dart';
import 'package:metromony_app/screens/onboarding_screen.dart';

void main() {
  testWidgets('App starts with onboarding screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the onboarding screen widget is loaded.
    expect(find.byType(OnboardingScreen), findsOneWidget);
  });
}
