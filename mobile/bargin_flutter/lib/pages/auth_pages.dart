import 'package:flutter/material.dart';
import '../l10n/bargin_strings.dart';
import '../theme/bargin_theme.dart';
import '../widgets/bargin_brand_logo.dart';
import '../widgets/eyebrow_pill.dart';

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
    final email = _emailController.text.trim();
    final pass = _passwordController.text;
    if (!email.contains('@')) {
      setState(() {
        _errorText = widget.strings.pick(
          'Please enter a valid email address.',
          'لطفاً یک آدرس ایمیل معتبر وارد کنید.',
        );
      });
      return;
    }
    if (pass.length < 8) {
      setState(() {
        _errorText = widget.strings.pick(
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
    final isFa = s.isFa;

    return Scaffold(
      backgroundColor: BarginColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: BarginColors.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: BarginBrandLogo(size: 28, label: s.brand),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: OutlinedButton.icon(
              onPressed: widget.onToggleLanguage,
              icon: const Icon(Icons.language_rounded, size: 15),
              label: Text(s.switchLangLabel),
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
                child: EyebrowPill(text: s.memberDesk),
              ),
              const SizedBox(height: 14),
              Text(
                s.welcomeBack,
                style: BarginTheme.editorialStyle(
                  isFa,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: BarginColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s.authDesc,
                style: const TextStyle(
                  fontSize: 13,
                  color: BarginColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Container(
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
                            s.cloudActive,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: BarginColors.primary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            s.cloudDesc,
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
              ),
              const SizedBox(height: 18),
              if (_errorText != null) ...[
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Text(
                    _errorText!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputDecoration(
                  label: s.emailLabel,
                  icon: Icons.mail_outline_rounded,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: _inputDecoration(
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
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: BarginColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  s.enterLibrary,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    s.newToFellowship,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: BarginColors.textSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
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
                    child: Text(
                      s.requestMembership,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: BarginColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 19, color: BarginColors.primary),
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
}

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
    final isFa = s.isFa;

    return Scaffold(
      backgroundColor: BarginColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: BarginColors.primary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: BarginBrandLogo(size: 28, label: s.brand),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: OutlinedButton.icon(
              onPressed: widget.onToggleLanguage,
              icon: const Icon(Icons.language_rounded, size: 15),
              label: Text(s.switchLangLabel),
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
                child: EyebrowPill(text: s.registerDesk),
              ),
              const SizedBox(height: 14),
              Text(
                s.registerTitle,
                style: BarginTheme.editorialStyle(
                  isFa,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: BarginColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s.registerDesc,
                style: const TextStyle(
                  fontSize: 13,
                  color: BarginColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              if (_errorText != null) ...[
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Text(
                    _errorText!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _firstNameController,
                      decoration: _dec(s.firstNameLabel, Icons.person_outline),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _lastNameController,
                      decoration: _dec(s.lastNameLabel, Icons.badge_outlined),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _birthController,
                decoration: _dec(
                  '${s.birthDateLabel} (YYYY-MM-DD)',
                  Icons.calendar_today_outlined,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _dec(s.emailLabel, Icons.mail_outline_rounded),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: _dec(s.passwordLabel, Icons.lock_outline_rounded),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _confirmController,
                obscureText: true,
                decoration:
                    _dec(s.confirmPasswordLabel, Icons.lock_outline_rounded),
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
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: BarginColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  s.createAccount,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    s.alreadyMember,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: BarginColors.textSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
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
                    child: Text(
                      s.signIn,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: BarginColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _dec(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 18, color: BarginColors.primary),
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
}
