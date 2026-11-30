import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swag_post/routes/device_switcher.dart';
import 'package:swag_post/routes/routes_name.dart';

void main() {
  test('RoutesName exposes expected route paths', () {
    expect(RoutesName.workSpaceHome, '/workspace-home');
    expect(RoutesName.requestCreate, '/request/create');
  });

  testWidgets('DeviceViewSwitcher renders mobileView below 720px',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: DeviceViewSwitcher(
          mobileView: Text('Mobile View'),
          desktopView: Text('Desktop View'),
        ),
      ),
    );

    expect(find.text('Mobile View'), findsOneWidget);
    expect(find.text('Desktop View'), findsNothing);
  });

  testWidgets('DeviceViewSwitcher renders desktopView at 720px or wider',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1024, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: DeviceViewSwitcher(
          mobileView: Text('Mobile View'),
          desktopView: Text('Desktop View'),
        ),
      ),
    );

    expect(find.text('Desktop View'), findsOneWidget);
    expect(find.text('Mobile View'), findsNothing);
  });
}
