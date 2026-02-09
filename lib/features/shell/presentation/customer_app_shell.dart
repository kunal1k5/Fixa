import 'package:flutter/material.dart';

import 'app_shell.dart';

class CustomerAppShell extends StatelessWidget {
  const CustomerAppShell({this.initialTab = AppShellTab.home, super.key});

  final AppShellTab initialTab;

  @override
  Widget build(BuildContext context) {
    return AppShell(initialTab: initialTab);
  }
}
