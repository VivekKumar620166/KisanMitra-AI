import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/agri_card.dart';
import '../../../../shared/widgets/agri_status_badge.dart';
import '../../domain/entities/crop_diagnosis_entity.dart';

class OutboxReportCard extends StatelessWidget {
  final CropDiagnosisEntity report;

  const OutboxReportCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final synced = report.syncStatus == OutboxSyncStatus.synced;
    return AgriCard(
      margin: const EdgeInsets.only(bottom: AgriDimens.spaceSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${report.crop.name.toUpperCase()} · ${report.leafCondition}',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              AgriStatusBadge(
                label: report.syncStatus.name.toUpperCase(),
                isSynced: synced,
              ),
            ],
          ),
          const SizedBox(height: AgriDimens.spaceSm / 2),
          Text(
            report.advisorySummary,
            style: const TextStyle(color: AgriColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
