import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AgriCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const AgriCard({
    super.key,
    required this.child,
    this.margin,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding ?? const EdgeInsets.all(AgriDimens.spaceLg),
      decoration: BoxDecoration(
        color: AgriColors.surfaceCard,
        borderRadius: BorderRadius.circular(AgriDimens.radiusCard),
        border: Border.all(color: AgriColors.border),
      ),
      child: child,
    );
  }
}
