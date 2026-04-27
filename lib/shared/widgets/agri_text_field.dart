import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AgriTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  const AgriTextField({
    super.key,
    required this.controller,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: AgriColors.surfaceCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AgriDimens.radiusCard),
          borderSide: const BorderSide(color: AgriColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AgriDimens.radiusCard),
          borderSide: const BorderSide(color: AgriColors.border),
        ),
      ),
    );
  }
}
