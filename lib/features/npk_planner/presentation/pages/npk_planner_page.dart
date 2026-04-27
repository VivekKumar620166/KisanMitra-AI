import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/agri_l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/agri_card.dart';
import '../../../../shared/widgets/agri_chip_strip.dart';
import '../../../../shared/widgets/agri_metric_row.dart';
import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../../crop_advisor/presentation/bloc/crop_advisor_bloc.dart';
import '../bloc/npk_planner_bloc.dart';

class NpkPlannerPage extends StatelessWidget {
  const NpkPlannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.select((CropAdvisorBloc bloc) => bloc.state.locale);
    final l10n = AgriL10n(locale);
    return BlocBuilder<NpkPlannerBloc, NpkPlannerState>(
      builder: (context, state) {
        final rec = state.recommendation;
        return ListView(
          padding: const EdgeInsets.all(AgriDimens.spaceLg),
          children: [
            AgriChipStrip<CropType>(
              options: CropType.values
                  .map((c) => AgriChipOption(value: c, label: l10n.cropLabel(c)))
                  .toList(),
              selected: rec.crop,
              onSelected: (crop) => context.read<NpkPlannerBloc>().add(NpkCropChanged(crop)),
            ),
            const SizedBox(height: AgriDimens.spaceMd),
            AgriCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.formatAreaHeading(rec.acres),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: AgriDimens.spaceSm),
                  Text(
                    l10n.formatNpkSummary(
                      ureaKg: rec.ureaKg,
                      dapKg: rec.dapKg,
                      mopKg: rec.mopKg,
                    ),
                  ),
                  Slider(
                    min: 0.5,
                    max: 15.0,
                    divisions: 29,
                    value: rec.acres,
                    onChanged: (v) => context.read<NpkPlannerBloc>().add(NpkAcresChanged(v)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AgriDimens.spaceMd),
            AgriCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.soilAmendmentHeading,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: AgriDimens.spaceSm),
                  AgriMetricRow(
                    label: l10n.formatSoilPhLabel(rec.soilPh),
                    value: l10n.formatAmendmentAdvice(
                      limeKg: rec.limeKg,
                      gypsumKg: rec.gypsumKg,
                    ),
                  ),
                  Slider(
                    min: 4.5,
                    max: 9.0,
                    divisions: 18,
                    value: rec.soilPh,
                    onChanged: (v) => context.read<NpkPlannerBloc>().add(NpkSoilPhChanged(v)),
                  ),
                  const SizedBox(height: AgriDimens.spaceSm / 2),
                  Text(
                    l10n.formatSplitUreaLabel(
                      basalKg: rec.basalUreaKg,
                      topDressKg: rec.topDressUreaKg,
                    ),
                    style: const TextStyle(color: AgriColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
