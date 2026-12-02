import 'package:flutter/material.dart';
import 'localized_text.dart';

/// Represents a canonical author or curator in the archive.
class CuratorAuthor {
  final String id;
  final LocalizedText name;
  final LocalizedText role;
  final LocalizedText description;
  final LocalizedText worksCount;
  final LocalizedText country;
  final String region;
  final List<String> categories;
  final int works;
  final int followers;
  final int born;
  final int? died;
  final String? assetImage;
  final Color avatarTint;

  const CuratorAuthor({
    required this.id,
    required this.name,
    required this.role,
    required this.description,
    required this.worksCount,
    required this.country,
    required this.region,
    required this.categories,
    required this.works,
    required this.followers,
    required this.born,
    this.died,
    this.assetImage,
    this.avatarTint = const Color(0xFF0E6760),
  });

  String lifeSpan(bool isFa) {
    if (died != null) return '$born – $died';
    return isFa ? 'متولد $born' : 'b. $born';
  }
}
