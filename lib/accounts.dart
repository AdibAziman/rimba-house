import 'package:flutter/material.dart';

import 'theme.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({
    super.key,
    required this.signup,
    required this.onSwitch,
    required this.onContinue,
  });

  final bool signup;
  final VoidCallback onSwitch;
  final ValueChanged<String> onContinue;

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  bool _showPassword = false;

  @override
  void dispose() {
    _name.dispose();
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      (value ?? '').trim().isEmpty ? 'Enter this field.' : null;

  void _continue() {
    if (!_form.currentState!.validate()) return;
    final name = widget.signup
        ? _name.text.trim()
        : _identifier.text.trim().split('@').first;
    widget.onContinue(name);
  }

  Widget _field(
    String label,
    IconData icon, {
    TextEditingController? controller,
    String? Function(String?)? validate,
    bool password = false,
    bool toggle = false,
    bool email = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        autocorrect: false,
        keyboardType: email ? TextInputType.emailAddress : null,
        obscureText: password && !_showPassword,
        validator: validate ?? _required,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20),
          suffixIcon: toggle
              ? IconButton(
                  tooltip: _showPassword ? 'Hide password' : 'Show password',
                  onPressed: () =>
                      setState(() => _showPassword = !_showPassword),
                  icon: Icon(
                      _showPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20),
                )
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final signup = widget.signup;
    return Scaffold(
      body: PageScroll(
        maxWidth: 480,
        child: AutofillGroup(
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Align(
                    alignment: Alignment.centerLeft, child: BrandMark()),
                const SizedBox(height: 17),
                ClipRRect(
                  borderRadius: BorderRadius.circular(17),
                  child: Image.asset('assets/retreat.jpg',
                      height: signup ? 132 : 182,
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, .34)),
                ),
                const SizedBox(height: 18),
                Heading(signup ? 'Create your account' : 'Welcome back'),
                const SizedBox(height: 6),
                Text(
                    signup
                        ? 'Set up your profile to explore the hotel.'
                        : 'Log in to plan your stay in Kuching.',
                    style: const TextStyle(color: muted)),
                const SizedBox(height: 17),
                if (signup)
                  _field('Full name', Icons.person_outline, controller: _name),
                _field(
                  signup ? 'Email address' : 'Email or username',
                  Icons.alternate_email,
                  controller: _identifier,
                  email: signup,
                  validate: signup
                      ? (value) {
                          if (_required(value) != null) {
                            return 'Enter your email address.';
                          }
                          return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                                  .hasMatch(value!.trim())
                              ? null
                              : 'Enter a valid email address.';
                        }
                      : null,
                ),
                _field('Password', Icons.lock_outline,
                    controller: _password, password: true, toggle: true),
                if (signup)
                  _field(
                    'Confirm password',
                    Icons.lock_reset_outlined,
                    password: true,
                    validate: (value) =>
                        value == _password.text && value!.isNotEmpty
                            ? null
                            : 'Passwords must match.',
                  ),
                const SizedBox(height: 3),
                FilledButton(
                    onPressed: _continue,
                    child: Text(signup ? 'Sign up' : 'Log in')),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: widget.onSwitch,
                  child: Text(signup
                      ? 'Already have an account? Log in'
                      : 'New to Rimba House? Sign up'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
