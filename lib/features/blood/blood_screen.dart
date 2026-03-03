import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/l10n.dart';
import '../../state/providers.dart';

import '../../core/utils/format.dart';
import '../../core/widgets/number_field.dart';
import '../../core/widgets/section_card.dart';

import '../../domain/calculations/body_weight.dart';
import '../../domain/calculations/blood_volume.dart';
import '../../domain/calculations/allowable_blood_loss.dart';

class BloodScreen extends ConsumerStatefulWidget {
  const BloodScreen({super.key});

  @override
  ConsumerState<BloodScreen> createState() => _BloodScreenState();
}

class _BloodScreenState extends ConsumerState<BloodScreen> {
  double hbStart = 120;  // g/L
  double hbTarget = 80;  // g/L

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final caseAsync = ref.watch(activeCaseStreamProvider);

    return Scaffold(
      body: caseAsync.when(
        data: (caseModelOrNull) {
          if (caseModelOrNull == null) return Center(child: Text(t('no_active_case')));
          final c = caseModelOrNull;

          final ibw = idealBodyWeightKg(heightCm: c.patient.heightCm, sex: c.patient.sex);
          final calcW = calculationWeightKg(
            actual: c.patient.weightKg,
            ideal: ibw,
            mode: c.patient.calcWeightMode,
          );

          final ebv = estimatedBloodVolumeMl(calcWeightKg: calcW);
          final abl = allowableBloodLossMl(ebvMl: ebv, hbStart: hbStart, hbTarget: hbTarget);

          return ListView(
            children: [
              const SizedBox(height: 10),
              SectionCard(
                title: t('ebv_title'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Calculation weight: ${Fmt.kg(calcW)}"),
                    const SizedBox(height: 4),
                    Text("EBV: ${Fmt.ml(ebv)}"),
                  ],
                ),
              ),
              SectionCard(
                title: t('abl_title'),
                child: Column(
                  children: [
                    NumberField(
                      label: t('hb_start'),
                      initialValue: hbStart,
                      suffix: "g/L",
                      decimals: 0,
                      onChanged: (v) => setState(() => hbStart = v),
                    ),
                    const SizedBox(height: 8),
                    NumberField(
                      label: t('hb_target'),
                      initialValue: hbTarget,
                      suffix: "g/L",
                      decimals: 0,
                      onChanged: (v) => setState(() => hbTarget = v),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("ABL: ${Fmt.ml(abl)}", style: Theme.of(context).textTheme.titleLarge),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t('quick_percent_ebv'),
                child: Column(
                  children: [
                    for (final p in [1.0, 0.9, 0.8, 0.7, 0.6])
                      Row(
                        children: [
                          Expanded(child: Text("${(p * 100).round()}%")),
                          Expanded(child: Text(Fmt.ml(ebv * (1 - p)))),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}