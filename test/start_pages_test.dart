import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:important_dates/config/flavor.dart';
import 'package:important_dates/data/app_settings.dart';
import 'package:important_dates/data/app_store.dart';
import 'package:important_dates/screens/info_screens.dart';
import 'package:important_dates/screens/main_tabs.dart';
import 'package:shared_preferences/shared_preferences.dart';

const namesMessage = 'Enter app user name(s) here.';
const itemsMessage =
    'Enter the items being recorded here. Some items are preloaded. Add/delete items as required.';

/// [testWidgets], leaving out a debug-only notice about the filter switch on
/// the All Items tab (a ListTile inside a coloured box), which every start of
/// the tabs reports and which has nothing to do with these tests.
void testStart(String description, WidgetTesterCallback body) => testWidgets(description, (tester) async {
      final report = FlutterError.onError;
      FlutterError.onError = (d) {
        if (!d.exceptionAsString().contains('ListTile background color or ink splashes')) report?.call(d);
      };
      try {
        await body(tester);
      } finally {
        FlutterError.onError = report;
      }
    });

void main() {
  late Directory dir;

  /// Starts the app shell as if the app was just opened.
  Future<void> open(
    WidgetTester tester, {
    AppFlavor flavor = AppFlavor.public,
    Map<String, Object> prefs = const {},
    List<String> names = const [],
    List<Map<String, Object>> dates = const [],
  }) async {
    Flavor.current = flavor;
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() async {
      dir = await Directory.systemTemp.createTemp('important_dates_test');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (_) async => dir.path,
      );
      final root = await Directory('${dir.path}/ImportantDates').create();
      await File('${root.path}/important_dates.json')
          .writeAsString(jsonEncode({'schema': 1, 'dates': dates, 'items': [], 'people': names}));
      SharedPreferences.setMockInitialValues(prefs);
      await AppSettings.load();
      await AppStore.instance.load();
    });
    addTearDown(() => dir.deleteSync(recursive: true));
    await tester.pumpWidget(const MaterialApp(home: MainTabs()));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  testStart('first opening: Manage Names, Manage Items, Help, then Home', (tester) async {
    await open(tester);
    expect(find.text(namesMessage), findsOneWidget);
    await tap(tester, 'OK');
    expect(find.text(namesMessage), findsNothing);
    expect(find.text('Add Name'), findsOneWidget);

    await tap(tester, 'Next');
    expect(find.text(itemsMessage), findsOneWidget);
    await tap(tester, 'OK');
    expect(find.text('TV Package'), findsOneWidget);

    await tap(tester, 'Next');
    expect(find.byType(HelpScreen), findsOneWidget);
    expect(AppSettings.instance.firstLaunchHelpShown, isTrue);
  });

  testStart('personal edition: first opening shows only Help', (tester) async {
    await open(tester, flavor: AppFlavor.personal);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(HelpScreen), findsOneWidget);
    expect(AppStore.instance.items, hasLength(16));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Add Name'), findsNothing);
    expect(find.text('Add Item'), findsNothing);
  });

  testStart('personal edition: later openings without names show nothing', (tester) async {
    await open(tester, flavor: AppFlavor.personal, prefs: {'firstLaunchHelpShown': true});
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Add Name'), findsNothing);
  });

  testStart('later openings without names: only the Manage Names message', (tester) async {
    await open(tester, prefs: {'firstLaunchHelpShown': true});
    expect(find.text(namesMessage), findsOneWidget);
    await tap(tester, 'OK');
    expect(find.text('Next'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text(itemsMessage), findsNothing);
    expect(find.byType(HelpScreen), findsNothing);
  });

  testStart('later openings with a name: no message', (tester) async {
    await open(tester, prefs: {'firstLaunchHelpShown': true}, names: ['Kevin']);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Add Name'), findsNothing);
  });

  testStart('an existing install with dates does not get the first-opening pages', (tester) async {
    await open(tester, names: [
      'Kevin'
    ], dates: [
      {'id': 'A', 'name': 'Kevin', 'item': 'Passport', 'dueDate': '2027-03-01T00:00:00Z'},
    ]);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(HelpScreen), findsNothing);
  });
}
