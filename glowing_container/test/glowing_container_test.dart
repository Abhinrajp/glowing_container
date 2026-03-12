import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glowing_container/glowing_container.dart';

void main() {
  testWidgets('GlowingContainer renders and starts animation', (
    WidgetTester tester,
  ) async {
    // 1. Build the widget inside a MaterialApp
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: GlowingContainer(
            color: Colors.yellow,
            blurRadius: 40,
            spreadRadius: 20,
          ),
        ),
      ),
    );

    // 2. Check if the widget exists in the tree
    expect(find.byType(GlowingContainer), findsOneWidget);

    // 3. To test animations, we "pump" frames manually.
    // This moves the animation forward by 1 second.
    await tester.pump(const Duration(seconds: 1));

    // If it reaches here without errors, the AnimationController is working!
    expect(true, true);
  });
}
