/// Represents bilingual English and Dari/Persian text.
class LocalizedText {
  final String en;
  final String fa;

  const LocalizedText({required this.en, required this.fa});

  String get(bool isFa) => isFa ? fa : en;
}
