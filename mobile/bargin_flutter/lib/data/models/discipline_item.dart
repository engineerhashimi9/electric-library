import 'package:flutter/material.dart';
import 'localized_text.dart';

/// Represents a thematic scholarly discipline in the library codex.
class DisciplineItem {
  final String id;
  final LocalizedText name;
  final LocalizedText works;
  final String filterGenre;
  final String assetIcon;
  final IconData fallbackIcon;

  const DisciplineItem({
    required this.id,
    required this.name,
    required this.works,
    required this.filterGenre,
    required this.assetIcon,
    required this.fallbackIcon,
  });
}
