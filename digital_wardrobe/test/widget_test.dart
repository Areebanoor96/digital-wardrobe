import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:digital_wardrobe/app.dart';

void main() {
  testWidgets('shows onboarding entry point', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: DigitalWardrobeApp()));

    expect(find.text('Your closet, digitized'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
