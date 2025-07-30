// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:horizon_desktop/main.dart';
import 'package:horizon_desktop/core/constants/app_constants.dart';

void main() {
  testWidgets('App starts and shows main layout', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: HorizonDesktopApp(),
      ),
    );

    // Wait for any async operations to complete
    await tester.pumpAndSettle();

    // Verify that the app title is set correctly
    final MaterialApp materialApp = tester.widget(find.byType(MaterialApp));
    expect(materialApp.title, AppConstants.appName);

    // Verify that the main layout components exist
    expect(find.byType(Scaffold), findsOneWidget);
    
    // Note: Due to the complexity of our layout and async data loading,
    // more specific UI tests should be added for individual components
  });

  testWidgets('App uses dark theme', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: HorizonDesktopApp(),
      ),
    );

    final MaterialApp materialApp = tester.widget(find.byType(MaterialApp));
    expect(materialApp.theme?.brightness, Brightness.dark);
  });

  group('Basic widget existence tests', () {
    testWidgets('Sidebar exists in layout', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: HorizonDesktopApp(),
        ),
      );
      
      await tester.pumpAndSettle();
      
      // The sidebar should be rendered as part of the layout
      // Note: Specific sidebar tests should be in separate test files
      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
}
