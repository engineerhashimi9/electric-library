import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';

typedef FilterChipOption = ({String key, String en, String fa});

/// Horizontal scrollable strip of rounded filter chips.
class FilterChipStrip extends StatelessWidget {
  final List<FilterChipOption> options;
  final String selectedKey;
  final bool isFa;
  final ValueChanged<String> onSelected;

  const FilterChipStrip({
    super.key,
    required this.options,
    required this.selectedKey,
    required this.isFa,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final option = options[index];
          final active = selectedKey == option.key;
          return ChoiceChip(
            label: Text(isFa ? option.fa : option.en),
            selected: active,
            showCheckmark: false,
            onSelected: (_) => onSelected(option.key),
            labelStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: active ? Colors.white : BarginColors.textPrimary,
            ),
            selectedColor: BarginColors.primary,
            backgroundColor: Colors.white,
            side: BorderSide(
              color: active ? BarginColors.primary : BarginColors.borderColor,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          );
        },
      ),
    );
  }
}
