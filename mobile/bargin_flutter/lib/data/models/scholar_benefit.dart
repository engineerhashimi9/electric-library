import 'package:flutter/material.dart';
import 'localized_text.dart';

/// Represents a patron privilege item in the Endowed Scholar banner.
class ScholarBenefit {
  final String id;
  final LocalizedText title;
  final LocalizedText description;
  final IconData icon;

  const ScholarBenefit({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}
