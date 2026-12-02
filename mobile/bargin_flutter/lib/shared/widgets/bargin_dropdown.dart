import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';

/// Compact pill-shaped dropdown selector matching Bargin border & font tokens.
class BarginDropdown<T> extends StatelessWidget {
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T> onChanged;
  final bool isFa;
  final bool isExpanded;

  const BarginDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.isFa,
    this.isExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isDense: true,
          isExpanded: isExpanded,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 18,
            color: BarginColors.primary,
          ),
          style: TextStyle(
            fontFamily: BarginTheme.uiFont(isFa),
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: BarginColors.textPrimary,
          ),
          items: items,
          onChanged: (next) {
            if (next != null) onChanged(next);
          },
        ),
      ),
    );
  }
}
