import 'package:flutter/material.dart';
import '../../core/theme/bargin_theme.dart';

/// Shared empty state card for search, catalog, and favorites views.
class EmptyStateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback onAction;
  final bool isFa;

  const EmptyStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.onAction,
    required this.isFa,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 40,
            color: BarginColors.primaryLight,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: BarginTheme.editorialStyle(
              isFa,
              fontSize: 17.5,
              fontWeight: FontWeight.w800,
              color: BarginColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              color: BarginColors.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: onAction,
            style: ElevatedButton.styleFrom(
              backgroundColor: BarginColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(actionLabel),
          ),
        ],
      ),
    );
  }
}
