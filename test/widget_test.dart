import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/app/app.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  testWidgets('PARAS.EXE renders, skips intro, and scrolls cleanly on desktop and mobile',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const ParasExeApp());
    await tester.pump(const Duration(milliseconds: 400));

    // Skip Digital Awakening intro
    final skipBtn = find.text('SKIP INTRO');
    if (skipBtn.evaluate().isNotEmpty) {
      await tester.tap(skipBtn);
    }
    await tester.pump(const Duration(milliseconds: 1200));

    expect(find.text('PARAS.EXE // ONLINE'), findsOneWidget);
    expect(find.text('ENTER EXHIBITION'), findsOneWidget);

    // Scroll through Enter My Mind, Engineering DNA, Projects, Evolution, Next Chapter
    final scrollable = find.byType(Scrollable).first;
    await tester.fling(scrollable, const Offset(0, -2000), 1000);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.fling(scrollable, const Offset(0, -2600), 1000);
    await tester.pump(const Duration(milliseconds: 500));

    // Switch to mobile viewport and scroll through mobile exhibition & footer
    tester.view.physicalSize = const Size(390, 844);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.segment_rounded), findsOneWidget);

    await tester.fling(scrollable, const Offset(0, -3200), 1000);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.fling(scrollable, const Offset(0, -3200), 1000);
    await tester.pump(const Duration(milliseconds: 500));
  });
}
