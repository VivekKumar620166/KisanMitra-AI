import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AgriChipOption<T> {
  final T value;
  final String label;

  const AgriChipOption({required this.value, required this.label});
}

class AgriChipStrip<T> extends StatelessWidget {
  final List<AgriChipOption<T>> options;
  final T selected;
  final ValueChanged<T> onSelected;

  const AgriChipStrip({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AgriDimens.spaceSm,
      runSpacing: AgriDimens.spaceSm / 2,
      children: options.map((opt) {
        return ChoiceChip(
          label: Text(opt.label),
          selected: opt.value == selected,
          onSelected: (_) => onSelected(opt.value),
        );
      }).toList(),
    );
  }
}
