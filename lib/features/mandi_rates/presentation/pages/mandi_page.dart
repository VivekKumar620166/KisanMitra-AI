import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/agri_l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/agri_chip_strip.dart';
import '../../../crop_advisor/domain/entities/crop_diagnosis_entity.dart';
import '../../../crop_advisor/presentation/bloc/crop_advisor_bloc.dart';
import '../bloc/mandi_bloc.dart';
import '../widgets/mandi_rate_card.dart';

class MandiPage extends StatelessWidget {
  const MandiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.select((CropAdvisorBloc bloc) => bloc.state.locale);
    final l10n = AgriL10n(locale);
    return BlocBuilder<MandiBloc, MandiState>(
      builder: (context, state) {
        final stateOptions = [
          AgriChipOption<String?>(value: null, label: l10n.allStatesFilter),
          ...state.states.map((s) => AgriChipOption<String?>(value: s, label: s)),
        ];
        final cropOptions = [
          AgriChipOption<CropType?>(value: null, label: l10n.allCropsFilter),
          ...CropType.values.map((c) => AgriChipOption<CropType?>(value: c, label: l10n.cropLabel(c))),
        ];
        return ListView(
          padding: const EdgeInsets.all(AgriDimens.spaceLg),
          children: [
            AgriChipStrip<String?>(
              options: stateOptions,
              selected: state.selectedState,
              onSelected: (s) => context.read<MandiBloc>().add(MandiStateFilterChanged(s)),
            ),
            const SizedBox(height: AgriDimens.spaceSm),
            AgriChipStrip<CropType?>(
              options: cropOptions,
              selected: state.selectedCrop,
              onSelected: (c) => context.read<MandiBloc>().add(MandiCropFilterChanged(c)),
            ),
            const SizedBox(height: AgriDimens.spaceMd),
            if (state.rates.isEmpty)
              Center(child: Text(l10n.mandiEmpty))
            else
              ...state.rates.map((r) => MandiRateCard(rate: r, l10n: l10n)),
          ],
        );
      },
    );
  }
}
