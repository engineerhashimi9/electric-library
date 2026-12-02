import 'package:flutter/material.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../data/models/curator_author.dart';

/// Circular author portrait with a graceful editorial monogram fallback.
class AuthorAvatar extends StatelessWidget {
  final CuratorAuthor author;
  final double size;
  final bool isFa;
  final bool onDark;

  const AuthorAvatar({
    super.key,
    required this.author,
    required this.size,
    required this.isFa,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final name = author.name.get(isFa);
    final initial = name.isNotEmpty ? name.characters.first : 'A';
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: onDark
              ? BarginColors.mintGlow
              : BarginColors.primaryLight.withValues(alpha: 0.45),
          width: 1.6,
        ),
      ),
      child: ClipOval(
        child: author.assetImage != null
            ? Image.asset(
                author.assetImage!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _monogram(initial),
              )
            : _monogram(initial),
      ),
    );
  }

  Widget _monogram(String initial) {
    return Container(
      color: author.avatarTint,
      alignment: Alignment.center,
      child: Text(
        initial,
        style: BarginTheme.editorialStyle(
          isFa,
          fontSize: size * 0.38,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}
