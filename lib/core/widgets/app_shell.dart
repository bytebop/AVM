import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../i18n/l10n.dart';
import '../i18n/language_menu.dart';
import '../../state/providers.dart';
import '../../features/case_setup/case_setup_screen.dart';
import '../../features/volume/volume_screen.dart';
import '../../features/blood/blood_screen.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    const pages = [
      CaseSetupScreen(),
      VolumeScreen(),
      BloodScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(t('app_title')),
        actions: const [
          LanguageMenu(),
        ],
      ),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: t('tab_case'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.water_drop_outlined),
            label: t('tab_volume'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.bloodtype_outlined),
            label: t('tab_blood'),
          ),
        ],
      ),
    );
  }
}