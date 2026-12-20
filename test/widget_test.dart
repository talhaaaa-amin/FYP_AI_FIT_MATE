import 'dart:ui' show Size;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_fitmate/main.dart';

void main() {
  testWidgets('shows the FitMate onboarding screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    expect(find.text('AI FitMate'), findsOneWidget);
    expect(find.text('Getting Started'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('avoids overflow in a compact browser viewport', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    expect(find.text('Getting Started'), findsOneWidget);
    expect(tester.getSize(find.byType(Scaffold).first).width, 520);
    final firstCard = find
        .ancestor(
          of: find.text('Create your account'),
          matching: find.byType(Container),
        )
        .first;
    final firstCardRect = tester.getRect(firstCard);
    final firstTitleRect = tester.getRect(find.text('Create your account'));
    final firstSubtitleRect = tester.getRect(
      find.text('Sign up to personalize your program.'),
    );
    expect(firstTitleRect.bottom, lessThanOrEqualTo(firstCardRect.bottom));
    expect(firstSubtitleRect.bottom, lessThanOrEqualTo(firstCardRect.bottom));
    expect(tester.takeException(), isNull);
  });
}
