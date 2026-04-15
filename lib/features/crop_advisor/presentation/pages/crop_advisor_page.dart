import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/agri_l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/agri_button.dart';
import '../../../../shared/widgets/agri_chip_strip.dart';
import '../../../../shared/widgets/agri_text_field.dart';
import '../../domain/entities/crop_diagnosis_entity.dart';
import '../bloc/crop_advisor_bloc.dart';
import '../widgets/outbox_report_card.dart';

class CropAdvisorPage extends StatefulWidget {
  const CropAdvisorPage({super.key});

  @override
  State<CropAdvisorPage> createState() => _CropAdvisorPageState();
}

class _CropAdvisorPageState extends State<CropAdvisorPage> {
  final _symptomController = TextEditingController();

  @override
  void dispose() {
    _symptomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CropAdvisorBloc, CropAdvisorState>(
      builder: (context, state) {
        final l10n = AgriL10n(state.locale);
        final hasSynced = state.outbox.any((e) => e.syncStatus == OutboxSyncStatus.synced);
        return ListView(
          padding: const EdgeInsets.all(AgriDimens.spaceLg),
          children: [
            AgriChipStrip<CropType>(
              options: CropType.values
                  .map((c) => AgriChipOption(value: c, label: l10n.cropLabel(c)))
                  .toList(),
              selected: state.selectedCrop,
              onSelected: (crop) => context.read<CropAdvisorBloc>().add(AdvisorCropSelected(crop)),
            ),
            const SizedBox(height: AgriDimens.spaceMd),
            AgriTextField(
              controller: _symptomController,
              hintText: l10n.symptomInputHint,
            ),
            const SizedBox(height: AgriDimens.spaceSm),
            AgriButton(
              label: l10n.scanCropCta,
              onPressed: () {
                context.read<CropAdvisorBloc>().add(QueueLeafInspection(_symptomController.text));
                _symptomController.clear();
              },
            ),
            const SizedBox(height: AgriDimens.spaceSm),
            AgriButton(
              label: l10n.syncOutboxCta,
              variant: AgriButtonVariant.outlined,
              onPressed: state.isSyncing
                  ? null
                  : () => context.read<CropAdvisorBloc>().add(const SyncOutboxRequested()),
            ),
            if (hasSynced) ...[
              const SizedBox(height: AgriDimens.spaceSm),
              AgriButton(
                label: l10n.clearSyncedCta,
                variant: AgriButtonVariant.outlined,
                onPressed: () => context.read<CropAdvisorBloc>().add(const ClearSyncedRequested()),
              ),
            ],
            const SizedBox(height: AgriDimens.spaceLg),
            if (state.outbox.isEmpty)
              Center(child: Text(l10n.outboxEmpty))
            else
              ...state.outbox.map((item) => OutboxReportCard(report: item)),
          ],
        );
      },
    );
  }
}
