import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/blood/blood_screen.dart';
import '../../features/case_setup/case_setup_screen.dart';
import '../../features/volume/volume_screen.dart';
import '../../state/providers.dart';
import '../assets/app_assets.dart';
import '../i18n/l10n.dart';
import 'png_asset_icon.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int index = 0;

  String _langLabel(AppLang lang) {
    switch (lang) {
      case AppLang.en:
        return 'English';
      case AppLang.de:
        return 'Deutsch';
      case AppLang.fr:
        return 'Francais';
      case AppLang.es:
        return 'Espanol';
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);
    final cs = Theme.of(context).colorScheme;

    final pages = <Widget>[
      const CaseSetupScreen(),
      const VolumeScreen(),
      const BloodScreen(),
    ];

    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(t('menu_language'),
                    style: Theme.of(context).textTheme.titleMedium),
              ),
              for (final option in AppLang.values)
                RadioListTile<AppLang>(
                  value: option,
                  groupValue: lang,
                  title: Text(_langLabel(option)),
                  onChanged: (selected) async {
                    if (selected == null) return;
                    await ref
                        .read(languageControllerProvider.notifier)
                        .setLang(selected);
                    if (!context.mounted) return;
                    Navigator.of(context).pop();
                  },
                ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        toolbarHeight: 76,
        leadingWidth: 62,
        leading: Builder(
          builder: (ctx) => IconButton(
            tooltip: t('menu_language'),
            padding: const EdgeInsets.all(10),
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
            icon: const PngAssetIcon(
              assetPath: AppAssets.languagesIcon,
              size: 30,
              scale: 1.06,
            ),
          ),
        ),
        titleSpacing: 8,
        title: Row(
          children: [
            Image.asset(
              AppAssets.logo,
              width: 42,
              height: 42,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Text(
                  t('app_title'),
                  maxLines: 1,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ),
            IconButton(
              tooltip: t('app_info_dialog_title'),
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.all(8),
              constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              onPressed: () => _showAppInfoDialog(context, t),
              icon: const PngAssetIcon(
                assetPath: AppAssets.informationIcon,
                size: 28,
                scale: 1.04,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
            child: Row(
              children: [
                Expanded(
                  child: _TopTabButton(
                    label: t('tab_case'),
                    icon: const PngAssetIcon(
                      assetPath: AppAssets.caseFileIcon,
                      size: 26,
                      scale: 1.08,
                    ),
                    selected: index == 0,
                    onPressed: () => setState(() => index = 0),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _TopTabButton(
                    label: t('tab_volume'),
                    icon: const PngAssetIcon(
                      assetPath: AppAssets.volumeIcon,
                      size: 26,
                      scale: 1.08,
                    ),
                    selected: index == 1,
                    onPressed: () => setState(() => index = 1),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _TopTabButton(
                    label: t('tab_blood'),
                    icon: const PngAssetIcon(
                      assetPath: AppAssets.bloodDropIcon,
                      size: 26,
                      scale: 1.08,
                    ),
                    selected: index == 2,
                    onPressed: () => setState(() => index = 2),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: cs.outlineVariant),
          Expanded(
            child: KeyedSubtree(
              key: ValueKey('tab_$index'),
              child: pages[index],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopTabButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final bool selected;
  final VoidCallback onPressed;

  const _TopTabButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fg = selected ? cs.onPrimaryContainer : cs.onSurface;
    final bg = selected ? cs.primaryContainer : cs.surface;

    return FilledButton.icon(
      onPressed: onPressed,
      icon: Opacity(
        opacity: selected ? 1 : 0.82,
        child: icon,
      ),
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      style: FilledButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        side: BorderSide(
          color: selected ? cs.primary : cs.outlineVariant,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }
}

Future<void> _showAppInfoDialog(
  BuildContext context,
  String Function(String) t,
) {
  final textTheme = Theme.of(context).textTheme;

  Widget section(String heading, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          SelectableText(
            body,
            style: textTheme.bodyMedium?.copyWith(height: 1.45),
          ),
        ],
      ),
    );
  }

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(t('app_info_dialog_title')),
      scrollable: true,
      content: SizedBox(
        width: 620,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            section(t('app_info_about_heading'), t('app_info_about_body')),
            section(
              t('app_info_disclaimer_heading'),
              t('app_info_disclaimer_body'),
            ),
            section(
              t('app_info_not_medical_heading'),
              t('app_info_not_medical_body'),
            ),
            section(
              t('app_info_privacy_heading'),
              t('app_info_privacy_body'),
            ),
            section(
              t('app_info_feedback_heading'),
              t('app_info_feedback_body'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(t('close')),
        ),
      ],
    ),
  );
}
