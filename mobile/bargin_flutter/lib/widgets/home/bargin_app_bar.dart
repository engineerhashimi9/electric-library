import 'package:flutter/material.dart';
import '../../l10n/bargin_strings.dart';
import '../../theme/bargin_theme.dart';
import '../bargin_brand_logo.dart';

class BarginAppBar extends StatelessWidget {
  final BarginStrings strings;
  final int favoritesCount;
  final String? signedInName;
  final VoidCallback onToggleLanguage;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenFavorites;
  final VoidCallback onTapSignIn;

  const BarginAppBar({
    super.key,
    required this.strings,
    required this.favoritesCount,
    this.signedInName,
    required this.onToggleLanguage,
    required this.onOpenSearch,
    required this.onOpenFavorites,
    required this.onTapSignIn,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        border: const Border(
          bottom: BorderSide(color: BarginColors.borderLight, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: BarginColors.primary.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            children: [
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BarginBrandLogo(size: 30, label: strings.brand),
                ),
              ),
              const SizedBox(width: 8),
              // Language switcher pill (🌐 دری / EN)
              _HeaderOutlinedButton(
                onTap: onToggleLanguage,
                tooltip: 'Switch language',
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.language_rounded,
                      size: 14,
                      color: BarginColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      strings.switchLangLabel,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: BarginColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              // Quick search icon button
              _HeaderOutlinedButton(
                onTap: onOpenSearch,
                tooltip: strings.navExplore,
                padding: const EdgeInsets.all(6.5),
                child: const Icon(
                  Icons.search_rounded,
                  size: 16,
                  color: BarginColors.textPrimary,
                ),
              ),
              const SizedBox(width: 5),
              // Favorites icon button with live count badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  _HeaderOutlinedButton(
                    onTap: onOpenFavorites,
                    tooltip: strings.navFavorites,
                    padding: const EdgeInsets.all(6.5),
                    child: const Icon(
                      Icons.favorite_border_rounded,
                      size: 16,
                      color: BarginColors.textPrimary,
                    ),
                  ),
                  if (favoritesCount > 0)
                    Positioned.directional(
                      textDirection: Directionality.of(context),
                      top: -5,
                      end: -4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4.5,
                          vertical: 1.5,
                        ),
                        decoration: BoxDecoration(
                          color: BarginColors.primary,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: Text(
                          favoritesCount > 99 ? '99+' : '$favoritesCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 6),
              // Sign In button / Patron chip
              Material(
                color: signedInName != null
                    ? BarginColors.bgSecondary
                    : BarginColors.primary,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  onTap: onTapSignIn,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: signedInName != null
                        ? BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: BarginColors.borderColor),
                          )
                        : null,
                    child: Text(
                      signedInName != null
                          ? signedInName!.split(' ').first
                          : strings.signIn,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: signedInName != null
                            ? BarginColors.primary
                            : Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderOutlinedButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  final String tooltip;
  final EdgeInsetsGeometry padding;

  const _HeaderOutlinedButton({
    required this.onTap,
    required this.child,
    required this.tooltip,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: BarginColors.borderColor),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
