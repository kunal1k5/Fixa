import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';
import '../../chat/presentation/chat_screen.dart';
import '../../home/presentation/home_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../profile/presentation/legal_screen.dart';
import '../../repairs/presentation/customer/create_repair_flow_screen.dart';
import '../../repairs/presentation/customer/repairs_list_screen.dart';
import '../../utility/presentation/contact_us_screen.dart';
import '../../utility/presentation/faq_screen.dart';
import '../../utility/presentation/offers_screen.dart';
import '../../utility/presentation/raise_complaint_screen.dart';
import '../../utility/presentation/refurbished_phones_screen.dart';
import '../../utility/presentation/services_screen.dart';
import '../../utility/presentation/stores_screen.dart';
import 'app_drawer.dart';

enum AppShellTab { home, bookRepair, repairs, profile }

class NavigationController extends ChangeNotifier {
  NavigationController({AppShellTab initialTab = AppShellTab.home})
    : _currentIndex = initialTab.index;

  int _currentIndex;

  final List<GlobalKey<NavigatorState>> navigatorKeys =
      List<GlobalKey<NavigatorState>>.generate(
        AppShellTab.values.length,
        (int index) =>
            GlobalKey<NavigatorState>(debugLabel: 'tabNavigator_$index'),
      );

  int get currentIndex => _currentIndex;

  NavigatorState? get currentNavigator =>
      navigatorKeys[_currentIndex].currentState;

  bool get currentTabCanPop => currentNavigator?.canPop() ?? false;

  void selectTab(AppShellTab tab) => selectIndex(tab.index);

  void selectIndex(int index) {
    if (index == _currentIndex) return;
    _currentIndex = index;
    notifyListeners();
  }

  Future<bool> handleBackNavigation() async {
    final NavigatorState? navigator = currentNavigator;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
      return false;
    }

    if (_currentIndex != AppShellTab.home.index) {
      selectTab(AppShellTab.home);
      return false;
    }

    return true;
  }

  Future<void> openChatFromCurrentTab() async {
    final NavigatorState? navigator = currentNavigator;
    if (navigator == null) return;

    await navigator.push<void>(
      MaterialPageRoute<void>(builder: (_) => const ChatScreen()),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({this.initialTab = AppShellTab.home, super.key});

  final AppShellTab initialTab;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final NavigationController _navigationController;
  late final List<NavigatorObserver> _tabObservers;
  late final List<Widget> _tabNavigators;
  bool _stackRefreshScheduled = false;

  @override
  void initState() {
    super.initState();

    _navigationController = NavigationController(initialTab: widget.initialTab);
    _tabObservers = List<NavigatorObserver>.generate(
      AppShellTab.values.length,
      (_) => _TabStackObserver(onStackChanged: _onTabStackChanged),
    );
    _tabNavigators = <Widget>[
      _TabNavigator(
        navigatorKey:
            _navigationController.navigatorKeys[AppShellTab.home.index],
        observer: _tabObservers[AppShellTab.home.index],
        rootBuilder: (_) => HomeScreen(
          showAppBar: false,
          onBookRepairTap: () =>
              _navigationController.selectTab(AppShellTab.bookRepair),
          onTrackRepairTap: () =>
              _navigationController.selectTab(AppShellTab.repairs),
          onIssueTap: () =>
              _navigationController.selectTab(AppShellTab.bookRepair),
          onActiveRepairTap: () =>
              _navigationController.selectTab(AppShellTab.repairs),
          onBrandTap: () =>
              _navigationController.selectTab(AppShellTab.bookRepair),
        ),
      ),
      _TabNavigator(
        navigatorKey:
            _navigationController.navigatorKeys[AppShellTab.bookRepair.index],
        observer: _tabObservers[AppShellTab.bookRepair.index],
        rootBuilder: (_) => const CreateRepairFlowScreen(),
      ),
      _TabNavigator(
        navigatorKey:
            _navigationController.navigatorKeys[AppShellTab.repairs.index],
        observer: _tabObservers[AppShellTab.repairs.index],
        rootBuilder: (_) => const RepairsListScreen(),
      ),
      _TabNavigator(
        navigatorKey:
            _navigationController.navigatorKeys[AppShellTab.profile.index],
        observer: _tabObservers[AppShellTab.profile.index],
        rootBuilder: (_) => const ProfileScreen(),
      ),
    ];
  }

  @override
  void didUpdateWidget(covariant AppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialTab == widget.initialTab) return;

    // Defer tab sync to the next frame to avoid notifying listeners while
    // this widget tree is still building.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _navigationController.selectTab(widget.initialTab);
      _onTabStackChanged();
    });
  }

  @override
  void dispose() {
    _navigationController.dispose();
    super.dispose();
  }

  void _onTabStackChanged() {
    if (!mounted || _stackRefreshScheduled) return;
    _stackRefreshScheduled = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _stackRefreshScheduled = false;
      if (!mounted) return;
      setState(() {});
    });
  }

  String _titleForTab(int tabIndex) {
    switch (AppShellTab.values[tabIndex]) {
      case AppShellTab.home:
        return 'FIXA';
      case AppShellTab.bookRepair:
        return 'Book Repair';
      case AppShellTab.repairs:
        return 'My Orders';
      case AppShellTab.profile:
        return 'Profile';
    }
  }

  Future<void> _pushOnCurrentTab(Widget page) async {
    final NavigatorState? navigator = _navigationController.currentNavigator;
    if (navigator == null) return;

    await navigator.push<void>(MaterialPageRoute<void>(builder: (_) => page));

    _onTabStackChanged();
  }

  Future<void> _showLogoutConfirmation() async {
    final bool? shouldLogout = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        final TextTheme textTheme = Theme.of(context).textTheme;

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radius),
          ),
          title: Text(
            'Logout from FIXA?',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          content: Text(
            'This is a UI confirmation placeholder. You can sign in again anytime.',
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF5E6C8B),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true && mounted) {
      context.go('/login');
    }
  }

  Future<void> _onDrawerSelected(AppDrawerDestination destination) async {
    Navigator.of(context).pop();

    await Future<void>.delayed(const Duration(milliseconds: 120));
    if (!mounted) return;

    switch (destination) {
      case AppDrawerDestination.services:
        await _pushOnCurrentTab(const ServicesScreen());
        break;
      case AppDrawerDestination.stores:
        await _pushOnCurrentTab(const StoresScreen());
        break;
      case AppDrawerDestination.offers:
        await _pushOnCurrentTab(const OffersScreen());
        break;
      case AppDrawerDestination.raiseComplaints:
        await _pushOnCurrentTab(const RaiseComplaintScreen());
        break;
      case AppDrawerDestination.faq:
        await _pushOnCurrentTab(const FaqScreen());
        break;
      case AppDrawerDestination.refurbishedPhones:
        await _pushOnCurrentTab(const RefurbishedPhonesScreen());
        break;
      case AppDrawerDestination.contactUs:
        await _pushOnCurrentTab(const ContactUsScreen());
        break;
      case AppDrawerDestination.termsAndPrivacy:
        await _pushOnCurrentTab(const LegalScreen());
        break;
      case AppDrawerDestination.logout:
        await _showLogoutConfirmation();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _navigationController,
      builder: (BuildContext context, _) {
        final bool showShellAppBar = !_navigationController.currentTabCanPop;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, Object? result) {
            if (didPop) return;
            _navigationController.handleBackNavigation().then((
              bool shouldPopApp,
            ) {
              if (!shouldPopApp || !context.mounted) return;
              Navigator.of(context).pop(result);
            });
          },
          child: Scaffold(
            backgroundColor: AppColors.backgroundLight,
            appBar: showShellAppBar
                ? AppBar(
                    leading: Builder(
                      builder: (BuildContext context) {
                        return IconButton(
                          icon: const Icon(Icons.menu_rounded),
                          onPressed: () => Scaffold.of(context).openDrawer(),
                          tooltip: 'Open menu',
                        );
                      },
                    ),
                    title: Text(
                      _titleForTab(_navigationController.currentIndex),
                    ),
                  )
                : null,
            drawer: AppDrawer(onDestinationSelected: _onDrawerSelected),
            body: IndexedStack(
              index: _navigationController.currentIndex,
              children: _tabNavigators,
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: _navigationController.openChatFromCurrentTab,
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              child: const Icon(Icons.support_agent_rounded),
            ),
            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: _navigationController.currentIndex,
              onTap: _navigationController.selectIndex,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: const Color(0xFF7988A8),
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
              items: const <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.build_outlined),
                  activeIcon: Icon(Icons.build_rounded),
                  label: 'Book Repair',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.receipt_long_outlined),
                  activeIcon: Icon(Icons.receipt_long_rounded),
                  label: 'My Orders',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline_rounded),
                  activeIcon: Icon(Icons.person_rounded),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TabNavigator extends StatelessWidget {
  const _TabNavigator({
    required this.navigatorKey,
    required this.observer,
    required this.rootBuilder,
  });

  final GlobalKey<NavigatorState> navigatorKey;
  final NavigatorObserver observer;
  final WidgetBuilder rootBuilder;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      observers: <NavigatorObserver>[observer],
      onGenerateRoute: (RouteSettings settings) {
        return MaterialPageRoute<void>(
          builder: rootBuilder,
          settings: settings,
        );
      },
    );
  }
}

class _TabStackObserver extends NavigatorObserver {
  _TabStackObserver({required this.onStackChanged});

  final VoidCallback onStackChanged;

  void _notify() => onStackChanged();

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _notify();

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => _notify();

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _notify();

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _notify();
}
