import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/app/app.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  testWidgets('PortfolioApp renders and scrolls cleanly on desktop and mobile',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 1400));

    expect(find.text('PARAS LAXKAR'), findsWidgets);

    // Scroll through Hero, About, Expertise, and Projects on desktop
    final scrollable = find.byType(Scrollable).first;
    await tester.fling(scrollable, const Offset(0, -1800), 1000);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.fling(scrollable, const Offset(0, -2400), 1000);
    await tester.pump(const Duration(milliseconds: 500));

    // Resize to mobile viewport and scroll through Experience & Contact
    tester.view.physicalSize = const Size(390, 844);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);

    await tester.fling(scrollable, const Offset(0, -3500), 1000);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.fling(scrollable, const Offset(0, -3500), 1000);
    await tester.pump(const Duration(milliseconds: 500));
  });
}
