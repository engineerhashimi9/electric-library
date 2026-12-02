import 'package:flutter/material.dart';
import '../../core/l10n/bargin_strings.dart';
import '../../core/theme/bargin_theme.dart';
import 'sign_in_page.dart';
import 'widgets/auth_scaffold.dart';

/// Patron fellowship registration screen.
class SignUpPage extends StatefulWidget {
  final BarginStrings strings;
  final VoidCallback onToggleLanguage;
  final ValueChanged<String> onSignUpSuccess;

  const SignUpPage({
    super.key,
    required this.strings,
    required this.onToggleLanguage,
    required this.onSignUpSuccess,
  });

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _birthController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _agreed = true;
  String? _errorText;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _birthController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    final s = widget.strings;
    if (_firstNameController.text.trim().isEmpty ||
        _lastNameController.text.trim().isEmpty) {
      setState(() {
        _errorText = s.pick(
          'Please enter your first and last name.',
          'لطفاً نام و تخلص خود را وارد کنید.',
        );
      });
      return;
    }
    if (!_emailController.text.contains('@')) {
      setState(() {
        _errorText = s.pick(
          'Please enter a valid email address.',
          'لطفاً یک آدرس ایمیل معتبر وارد کنید.',
        );
      });
      return;
    }
    if (_passwordController.text.length < 8) {
      setState(() {
        _errorText = s.pick(
          'Passphrase must be at least 8 characters.',
          'گذرواژه باید حداقل ۸ کاراکتر باشد.',
        );
      });
      return;
    }
    if (_passwordController.text != _confirmController.text) {
      setState(() {
        _errorText = s.pick(
          'Passwords do not match.',
          'گذرواژه‌ها با هم مطابقت ندارند.',
        );
      });
      return;
    }
    if (!_agreed) {
      setState(() {
        _errorText = s.pick(
          'You must agree to the terms to continue.',
          'برای ادامه باید قوانین را بپذیرید.',
        );
      });
      return;
    }

    final fullName =
        '${_firstNameController.text.trim()} ${_lastNameController.text.trim()}';
    Navigator.of(context).pop();
    widget.onSignUpSuccess(fullName);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;

    return AuthScaffold(
      strings: s,
      eyebrow: s.registerDesk,
      title: s.registerTitle,
      subtitle: s.registerDesc,
      onToggleLanguage: widget.onToggleLanguage,
      children: [
        if (_errorText != null) ...[
          AuthErrorBanner(message: _errorText!),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _firstNameController,
                decoration: buildAuthInputDecoration(
                  label: s.firstNameLabel,
                  icon: Icons.person_outline,
                  iconSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _lastNameController,
                decoration: buildAuthInputDecoration(
                  label: s.lastNameLabel,
                  icon: Icons.badge_outlined,
                  iconSize: 18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _birthController,
          decoration: buildAuthInputDecoration(
            label: '${s.birthDateLabel} (YYYY-MM-DD)',
            icon: Icons.calendar_today_outlined,
            iconSize: 18,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: buildAuthInputDecoration(
            label: s.emailLabel,
            icon: Icons.mail_outline_rounded,
            iconSize: 18,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: buildAuthInputDecoration(
            label: s.passwordLabel,
            icon: Icons.lock_outline_rounded,
            iconSize: 18,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _confirmController,
          obscureText: true,
          decoration: buildAuthInputDecoration(
            label: s.confirmPasswordLabel,
            icon: Icons.lock_outline_rounded,
            iconSize: 18,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => setState(() => _agreed = !_agreed),
          borderRadius: BorderRadius.circular(10),
          child: Row(
            children: [
              Checkbox(
                value: _agreed,
                onChanged: (v) => setState(() => _agreed = v ?? false),
                activeColor: BarginColors.primary,
              ),
              Expanded(
                child: Text(
                  s.agreeTerms,
                  style: const TextStyle(
                    fontSize: 12,
                    color: BarginColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AuthPrimaryButton(label: s.createAccount, onPressed: _submit),
        const SizedBox(height: 14),
        AuthFooterPrompt(
          prompt: s.alreadyMember,
          actionLabel: s.signIn,
          onActionTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => SignInPage(
                  strings: s,
                  onToggleLanguage: widget.onToggleLanguage,
                  onSignInSuccess: widget.onSignUpSuccess,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
