import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AgriStatusBadge extends StatelessWidget {
  final String label;
  final bool isSynced;

  const AgriStatusBadge({
    super.key,
    required this.label,
    required this.isSynced,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AgriDimens.spaceSm,
        vertical: AgriDimens.spaceSm / 2,
      ),
      decoration: BoxDecoration(
        color: isSynced ? AgriColors.leafGreenBg : AgriColors.harvestAmberBg,
        borderRadius: BorderRadius.circular(AgriDimens.radiusChip),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSynced ? AgriColors.leafGreen : AgriColors.harvestAmber,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
