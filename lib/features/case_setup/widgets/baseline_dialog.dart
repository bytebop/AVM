import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/i18n/l10n.dart';
import '../../../state/providers.dart';

class BaselineDialogResult {
  final int urineStartMl;
  final int bloodLossStartMl;
  final Map<String, int> drainsStart;
  BaselineDialogResult({
    required this.urineStartMl,
    required this.bloodLossStartMl,
    required this.drainsStart,
  });
}

class BaselineDialog extends ConsumerStatefulWidget {
  const BaselineDialog({super.key});

  @override
  ConsumerState<BaselineDialog> createState() => _BaselineDialogState();
}

class _BaselineDialogState extends ConsumerState<BaselineDialog> {
  final urineCtrl = TextEditingController(text: "0");
  final bloodCtrl = TextEditingController(text: "0");
  final List<MapEntry<TextEditingController, TextEditingController>> drains = [];

  void addDrain() {
    setState(() {
      drains.add(
        MapEntry(
          TextEditingController(text: "Drain ${drains.length + 1}"),
          TextEditingController(text: "0"),
        ),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    addDrain();
  }

  @override
  void dispose() {
    urineCtrl.dispose();
    bloodCtrl.dispose();
    for (final drain in drains) {
      drain.key.dispose();
      drain.value.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    return AlertDialog(
      title: Text(t('baseline_at_start')),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: urineCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: false),
              decoration: InputDecoration(
                labelText: t('urine_foley_start'),
                suffixText: "mL",
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: bloodCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: false),
              decoration: InputDecoration(
                labelText: t('blood_loss_start'),
                suffixText: "mL",
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(t('drains_start'), style: Theme.of(context).textTheme.titleSmall),
            ),
            const SizedBox(height: 6),
            for (int i = 0; i < drains.length; i++)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: drains[i].key,
                      decoration: InputDecoration(labelText: t('drain_name')),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: drains[i].value,
                      keyboardType: const TextInputType.numberWithOptions(decimal: false),
                      decoration: const InputDecoration(labelText: "mL"),
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() {
                      drains[i].key.dispose();
                      drains[i].value.dispose();
                      drains.removeAt(i);
                    }),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: addDrain,
                icon: const Icon(Icons.add),
                label: Text(t('add_drain')),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop<BaselineDialogResult?>(null),
          child: Text(t('cancel')),
        ),
        FilledButton(
          onPressed: () {
            final urine = int.tryParse(urineCtrl.text) ?? 0;
            final blood = int.tryParse(bloodCtrl.text) ?? 0;
            final map = <String, int>{};
            for (final d in drains) {
              final id = d.key.text.trim();
              final ml = int.tryParse(d.value.text) ?? 0;
              if (id.isNotEmpty) map[id] = ml;
            }
            Navigator.of(context).pop(
              BaselineDialogResult(
                urineStartMl: urine,
                bloodLossStartMl: blood,
                drainsStart: map,
              ),
            );
          },
          child: Text(t('save_baseline')),
        ),
      ],
    );
  }
}
