import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

enum AgriButtonVariant { primary, outlined }

class AgriButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AgriButtonVariant variant;

  const AgriButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AgriButtonVariant.primary,
  });

  @override
  Widget build(BuildContext context) {
    return switch (variant) {
      AgriButtonVariant.primary => ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AgriColors.leafGreen,
            foregroundColor: AgriColors.bgDark,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AgriDimens.radiusChip),
            ),
          ),
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
      AgriButtonVariant.outlined => OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AgriColors.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AgriDimens.radiusChip),
            ),
          ),
          child: Text(label),
        ),
    };
  }
}
