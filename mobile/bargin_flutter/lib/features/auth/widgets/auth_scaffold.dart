import 'package:flutter/material.dart';
import '../../../core/l10n/bargin_strings.dart';
import '../../../core/theme/bargin_theme.dart';
import '../../../shared/widgets/bargin_brand_logo.dart';
import '../../../shared/widgets/eyebrow_pill.dart';

/// Shared scaffold & card container used by Sign In and Sign Up screens.
class AuthScaffold extends StatelessWidget {
  final BarginStrings strings;
  final String eyebrow;
  final String title;
  final String subtitle;
  final VoidCallback onToggleLanguage;
  final List<Widget> children;

  const AuthScaffold({
    super.key,
    required this.strings,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.onToggleLanguage,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final isFa = strings.isFa;

    return Scaffold(
      backgroundColor: BarginColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: BarginColors.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: BarginBrandLogo(size: 28, label: strings.brand),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: OutlinedButton.icon(
              onPressed: onToggleLanguage,
              icon: const Icon(Icons.language_rounded, size: 15),
              label: Text(strings.switchLangLabel),
              style: OutlinedButton.styleFrom(
                foregroundColor: BarginColors.primary,
                side: const BorderSide(color: BarginColors.borderColor),
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: BarginColors.borderColor),
            boxShadow: BarginTheme.softShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: EyebrowPill(text: eyebrow),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: BarginTheme.editorialStyle(
                  isFa,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: BarginColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: BarginColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// Inline validation error banner for auth forms.
class AuthErrorBanner extends StatelessWidget {
  final String message;

  const AuthErrorBanner({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Text(
        message,
        style: TextStyle(
          fontSize: 12,
          color: Colors.red.shade800,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Shared primary CTA button for Sign In / Sign Up forms.
class AuthPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const AuthPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: BarginColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Shared footer link prompt switching between Sign In and Sign Up.
class AuthFooterPrompt extends StatelessWidget {
  final String prompt;
  final String actionLabel;
  final VoidCallback onActionTap;

  const AuthFooterPrompt({
    super.key,
    required this.prompt,
    required this.actionLabel,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          prompt,
          style: const TextStyle(
            fontSize: 12.5,
            color: BarginColors.textSecondary,
          ),
        ),
        TextButton(
          onPressed: onActionTap,
          child: Text(
            actionLabel,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: BarginColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

/// Standardized input decoration for Bargin authentication fields.
InputDecoration buildAuthInputDecoration({
  required String label,
  required IconData icon,
  Widget? suffix,
  double iconSize = 19,
}) {
  return InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, size: iconSize, color: BarginColors.primary),
    suffixIcon: suffix,
    filled: true,
    fillColor: BarginColors.bgCardSubtle,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: BarginColors.borderColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: BarginColors.borderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(
        color: BarginColors.primaryLight,
        width: 1.5,
      ),
    ),
  );
}
