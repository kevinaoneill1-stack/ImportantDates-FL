import 'package:flutter/material.dart';

import '../config/flavor.dart';
import '../data/app_settings.dart';
import '../data/app_store.dart';
import 'all_items_screen.dart';
import 'calendar_screen.dart';
import 'home_screen.dart';
import 'info_screens.dart';
import 'manage_list_screen.dart';
import 'management_screen.dart';
import 'tools_screen.dart';

/// Persistent five-tab shell: Home, Items, Calendar, Tools, Manage.
/// Each tab keeps its own navigation stack, like the SwiftUI TabView.
class MainTabs extends StatefulWidget {
  const MainTabs({super.key});
  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _keys = List.generate(5, (_) => GlobalKey<NavigatorState>());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showStartPages());
  }

  /// Pages opened on top of Home when the app starts (Back goes on to the
  /// next one, then Home). The two Manage pages are in the public edition only:
  /// - Manage Names with its message, on every start while there are no names.
  /// - First opening only: Manage Items with its message, then Help &
  ///   Instructions. Existing installs that already hold dates are not new
  ///   users, so they are only marked as done.
  Future<void> _showStartPages() async {
    final s = AppSettings.instance;
    final store = AppStore.instance;
    final guided = !Flavor.usesFirebase;
    // The lists are empty only because the data file could not be read.
    if (guided && store.loadFailed) return;
    if (store.dates.isNotEmpty) s.firstLaunchHelpShown = true;
    final firstOpening = !s.firstLaunchHelpShown;

    if (guided && store.people.isEmpty) {
      await _openOnHome(ManageListScreen(
        kind: ManageListKind.names,
        introMessage: 'Enter app user name(s) here.',
        nextLabel: firstOpening ? 'Next' : null,
      ));
    }
    if (!firstOpening) return;
    if (guided && !s.manageItemsIntroShown && mounted) {
      s.manageItemsIntroShown = true;
      await _openOnHome(const ManageListScreen(
        kind: ManageListKind.items,
        introMessage: 'Enter the items being recorded here. Some items are preloaded. Add/delete items as required.',
        nextLabel: 'Next',
      ));
    }
    if (!mounted) return;
    s.firstLaunchHelpShown = true;
    await _openOnHome(const HelpScreen());
  }

  /// Completes when the page is closed.
  Future<void> _openOnHome(Widget page) async {
    if (!mounted) return;
    await _keys[0].currentState?.push<void>(MaterialPageRoute(builder: (_) => page));
  }

  static const _destinations = [
    (Icons.home_rounded, 'Home'),
    (Icons.view_list_rounded, 'Items'),
    (Icons.calendar_month_rounded, 'Calendar'),
    (Icons.grid_view_rounded, 'Tools'),
    (Icons.tune_rounded, 'Manage'),
  ];

  Widget _root(int i) => switch (i) {
        0 => const HomeScreen(),
        1 => const AllItemsScreen(),
        2 => const CalendarScreen(),
        3 => const ToolsScreen(),
        _ => const ManagementScreen(),
      };

  void _select(int i) {
    if (i == _index) {
      _keys[i].currentState?.popUntil((r) => r.isFirst);
    } else {
      setState(() => _index = i);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 1000;
    final stack = IndexedStack(
      index: _index,
      children: [
        for (var i = 0; i < 5; i++)
          Navigator(
            key: _keys[i],
            onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => _root(i)),
          ),
      ],
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final nav = _keys[_index].currentState;
        if (nav != null && nav.canPop()) {
          nav.pop();
        } else if (_index != 0) {
          setState(() => _index = 0);
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: wide
            ? Row(children: [
                NavigationRail(
                  selectedIndex: _index,
                  onDestinationSelected: _select,
                  labelType: NavigationRailLabelType.all,
                  destinations: [
                    for (final d in _destinations) NavigationRailDestination(icon: Icon(d.$1), label: Text(d.$2)),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: stack),
              ])
            : stack,
        bottomNavigationBar: wide
            ? null
            : NavigationBar(
                selectedIndex: _index,
                onDestinationSelected: _select,
                height: 66,
                destinations: [
                  for (final d in _destinations) NavigationDestination(icon: Icon(d.$1), label: d.$2),
                ],
              ),
      ),
    );
  }
}
