import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/l10n.dart';
import '../../core/i18n/language_menu.dart';
import '../../state/providers.dart';

import '../../domain/models/fluid_event.dart';

import '../../domain/calculations/body_weight.dart';
import '../../domain/calculations/derive_totals.dart';

import '../../core/utils/format.dart';
import '../../core/widgets/big_number_tile.dart';
import '../../core/utils/enums.dart';

class LockScreen extends ConsumerWidget {
  const LockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final now = ref.watch(tickerProvider);
    final caseAsync = ref.watch(activeCaseStreamProvider);
    final eventsAsync = ref.watch(eventsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(t('lock_mode')),
        actions: const [LanguageMenu()],
      ),
      body: caseAsync.when(
        data: (caseModelOrNull) {
          if (caseModelOrNull == null) return Center(child: Text(t('no_active_case')));
          final c = caseModelOrNull;

          return eventsAsync.when(
            data: (eventsAny) {
              final events = (eventsAny).cast<FluidEvent>();

              final ibw = idealBodyWeightKg(heightCm: c.patient.heightCm, sex: c.patient.sex);
              final calcW = calculationWeightKg(
                actual: c.patient.weightKg,
                ideal: ibw,
                mode: c.patient.calcWeightMode,
              );

              final totals = deriveTotals(c: c, events: events, now: now, calcWeightKg: calcW);

              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    BigNumberTile(label: t('target_total'), value: Fmt.ml(totals.targetTotalMl), icon: Icons.flag_outlined),
                    const SizedBox(height: 8),
                    BigNumberTile(label: t('actual_intake'), value: Fmt.ml(totals.actualTotalMl), icon: Icons.water_drop_outlined),
                    const SizedBox(height: 8),
                    BigNumberTile(
                      label: t('delta_actual_minus_target'),
                      value: "${totals.deltaMl >= 0 ? '+' : ''}${Fmt.ml(totals.deltaMl)}",
                      icon: Icons.swap_vert,
                      valueColor: totals.deltaMl >= 0 ? Colors.green : Colors.red,
                    ),
                    const SizedBox(height: 12),
                    Text(t('quick_intake_add')),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton(
                          onPressed: () => ref.read(eventsControllerProvider).addIntake(
                            caseId: c.id,
                            amountMl: 100,
                            category: IntakeCategory.crystalloid,
                          ),
                          child: const Text("+100"),
                        ),
                        FilledButton(
                          onPressed: () => ref.read(eventsControllerProvider).addIntake(
                            caseId: c.id,
                            amountMl: 250,
                            category: IntakeCategory.crystalloid,
                          ),
                          child: const Text("+250"),
                        ),
                        FilledButton(
                          onPressed: () => ref.read(eventsControllerProvider).addIntake(
                            caseId: c.id,
                            amountMl: 500,
                            category: IntakeCategory.crystalloid,
                          ),
                          child: const Text("+500"),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Text("Use Volume tab for full controls."),
                  ],
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text("Error: $e")),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}
