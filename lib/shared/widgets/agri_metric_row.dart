import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AgriMetricRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const AgriMetricRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AgriDimens.spaceSm / 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AgriColors.textSecondary),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: valueColor ?? AgriColors.leafGreen,
                ),
          ),
        ],
      ),
    );
  }
}
