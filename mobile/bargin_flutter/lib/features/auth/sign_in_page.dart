import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import 'sign_up_page.dart';
import 'widgets/auth_scaffold.dart';

/// Patron sign-in screen for accessing synchronized shelves and marginalia.
class SignInPage extends StatefulWidget {
  final BarginStrings strings;
  final VoidCallback onToggleLanguage;
  final ValueChanged<String> onSignInSuccess;

  const SignInPage({
    super.key,
    required this.strings,
    required this.onToggleLanguage,
    required this.onSignInSuccess,
  });

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _emailController =
      TextEditingController(text: 'clara.vane@lumina.org');
  final _passwordController =
      TextEditingController(text: 'archival-scholar-2024');
  bool _obscurePassword = true;
  bool _keepActive = true;
  String? _errorText;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final s = widget.strings;
    final email = _emailController.text.trim();
    final pass = _passwordController.text;

    if (!email.contains('@')) {
      setState(() {
        _errorText = s.pick(
          'Please enter a valid email address.',
          'لطفاً یک آدرس ایمیل معتبر وارد کنید.',
        );
      });
      return;
    }
    if (pass.length < 8) {
      setState(() {
        _errorText = s.pick(
          'Password must be at least 8 characters.',
          'گذرواژه باید حداقل ۸ کاراکتر باشد.',
        );
      });
      return;
    }

    final rawName = email.split('@').first.replaceAll(RegExp(r'[._-]+'), ' ');
    final displayName = rawName
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');

    Navigator.of(context).pop();
    widget.onSignInSuccess(displayName.isEmpty ? 'Clara' : displayName);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;

    return AuthScaffold(
      strings: s,
      eyebrow: s.memberDesk,
      title: s.welcomeBack,
      subtitle: s.authDesc,
      onToggleLanguage: widget.onToggleLanguage,
      children: [
        _ArchivalCloudNotice(title: s.cloudActive, subtitle: s.cloudDesc),
        const SizedBox(height: 18),
        if (_errorText != null) ...[
          AuthErrorBanner(message: _errorText!),
          const SizedBox(height: 12),
        ],
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: buildAuthInputDecoration(
            label: s.emailLabel,
            icon: Icons.mail_outline_rounded,
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          decoration: buildAuthInputDecoration(
            label: s.passwordLabel,
            icon: Icons.lock_outline_rounded,
            suffix: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 19,
              ),
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => setState(() => _keepActive = !_keepActive),
          borderRadius: BorderRadius.circular(10),
          child: Row(
            children: [
              Checkbox(
                value: _keepActive,
                onChanged: (v) => setState(() => _keepActive = v ?? true),
                activeColor: BarginColors.primary,
              ),
              Expanded(
                child: Text(
                  s.keepActive,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: BarginColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AuthPrimaryButton(label: s.enterLibrary, onPressed: _submit),
        const SizedBox(height: 14),
        AuthFooterPrompt(
          prompt: s.newToFellowship,
          actionLabel: s.requestMembership,
          onActionTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => SignUpPage(
                  strings: s,
                  onToggleLanguage: widget.onToggleLanguage,
                  onSignUpSuccess: widget.onSignInSuccess,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _ArchivalCloudNotice extends StatelessWidget {
  final String title;
  final String subtitle;

  const _ArchivalCloudNotice({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: BarginColors.bgSecondary,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: BarginColors.borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.verified_user_outlined,
            size: 20,
            color: BarginColors.primaryLight,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: BarginColors.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: BarginColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
