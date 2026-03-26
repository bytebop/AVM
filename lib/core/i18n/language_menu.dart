import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'l10n.dart';
import '../../state/providers.dart';

class LanguageMenu extends ConsumerWidget {
  const LanguageMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    return PopupMenuButton<AppLang>(
      icon: const Icon(Icons.language),
      tooltip: t('menu_language'),
      onSelected: (newLang) => ref.read(languageControllerProvider.notifier).setLang(newLang),
      itemBuilder: (_) => [
        const PopupMenuItem(value: AppLang.en, child: Text('English')),
        const PopupMenuItem(value: AppLang.de, child: Text('Deutsch')),
        const PopupMenuItem(value: AppLang.fr, child: Text('Francais')),
        const PopupMenuItem(value: AppLang.es, child: Text('Espanol')),
      ],
    );
  }
}
