import 'package:flutter/material.dart';
import 'localized_text.dart';

/// Represents a cataloged edition, monograph, or audiobook in Bargin.
class BookItem {
  final String id;
  final LocalizedText title;
  final LocalizedText author;
  final LocalizedText genre;
  final LocalizedText tag;
  final LocalizedText description;
  final LocalizedText curatorNote;
  final LocalizedText quote;
  final LocalizedText publisher;
  final LocalizedText language;
  final String format; // 'ebook' | 'audio' | 'hardcover'
  final String favoriteCategory;
  final String rating;
  final String reviews;
  final String coverUrl;
  final String pages;
  final String year;
  final String isbn;
  final String fileSize;
  final String shelf;
  final bool available;
  final String? duration;
  final List<Color> fallbackGradient;

  const BookItem({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.tag,
    required this.description,
    required this.curatorNote,
    required this.quote,
    required this.publisher,
    required this.language,
    required this.format,
    required this.favoriteCategory,
    required this.rating,
    required this.reviews,
    required this.coverUrl,
    required this.pages,
    required this.year,
    required this.isbn,
    required this.fileSize,
    required this.shelf,
    this.available = true,
    this.duration,
    required this.fallbackGradient,
  });

  double get numericRating => double.tryParse(rating) ?? 4.7;
}
