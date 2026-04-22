import 'package:flutter/material.dart';
import '../../../../core/constants/agri_l10n.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/agri_card.dart';
import '../../../../shared/widgets/agri_status_badge.dart';
import '../../domain/entities/mandi_rate_entity.dart';

class MandiRateCard extends StatelessWidget {
  final MandiRateEntity rate;
  final AgriL10n l10n;

  const MandiRateCard({
    super.key,
    required this.rate,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return AgriCard(
      margin: const EdgeInsets.only(bottom: AgriDimens.spaceSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  rate.mandiName,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              AgriStatusBadge(
                label: l10n.formatMspDelta(rate.mspDelta),
                isSynced: rate.isAboveMsp,
              ),
            ],
          ),
          const SizedBox(height: AgriDimens.spaceSm / 2),
          Text(
            '${l10n.cropLabel(rate.crop)} · ${l10n.formatMandiPrice(rate.modalPricePerQuintal)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AgriDimens.spaceSm / 2),
          Text(
            l10n.formatMandiMeta(
              stateName: rate.stateName,
              arrivalsTonnes: rate.arrivalsTonnes,
            ),
            style: const TextStyle(color: AgriColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
