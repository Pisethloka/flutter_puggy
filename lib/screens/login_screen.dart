import 'package:flutter/material.dart';
import 'package:notebook/screens/main_shell.dart';
import 'package:notebook/theme/app_colors.dart';
import 'package:notebook/theme/app_theme.dart';
import 'package:notebook/widgets/coral_accent_pill.dart';
import 'package:notebook/widgets/coral_wave_header.dart';
import 'package:notebook/widgets/underline_input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignIn() {
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email and password.')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Tapping anywhere outside a text field dismisses the mobile keyboard
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CoralWaveHeader(height: 224),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeader(),
                              const SizedBox(height: 24),
                              _buildForm(),
                              const Spacer(),
                              _buildFooter(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  //   Screen title, coral accent bar, and tagline/
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Sign in', style: AppTheme.h1),
        const SizedBox(height: 4),
        const CoralAccentPill(width: 45),
        const SizedBox(height: 8),
        Text(
          'PuggyNotes - A little space for your thought.',
          style: AppTheme.subtitle,
        ),
      ],
    );
  }

  Widget _buildForm() {
    return Column(
      children: [
        UnderlineInputField(
          label: 'Email',
          hintText: 'pisethlokaa@gmail.com',
          icon: Icons.mail_outline,
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          obscureText: false,
        ),
        const SizedBox(height: 24),
        UnderlineInputField(
          hintText: 'Enter your password',
          icon: Icons.lock_outline,
          controller: _passwordController,
          obscureText: _hidePassword,
          textInputAction: TextInputAction.done,
          //   Pressing done submits the form
          suffixIcon: GestureDetector(
            onTap: () => setState(() => _hidePassword = !_hidePassword),
            // HitTestBehavior.opaque used here so that tapping anywhere inside the widget's box works,
            // even on empty/ transparent space
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Icon(
                _hidePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 18,
                color: AppColors.muted,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        _buildOptionsRow(),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton(
            onPressed: _onSignIn,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.crimson,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text('Sign in', style: AppTheme.buttonLinks),
          ),
        ),
      ],
    );
  }

  Widget _buildOptionsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          /*
          * onTap: Runs when the user taps the widget
          * If _rememberMe as false, it becomes true (checked)
          * If _rememberMe was true, it becomes false (unchecked)
          * */
          onTap: () => setState(() => _rememberMe = !_rememberMe),
          child: Row(
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: Checkbox(
                  value: _rememberMe,
                  activeColor: AppColors.crimson,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  onChanged: (value) {
                    setState(() => _rememberMe = value ?? false);
                  },
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Remember Me',
                style: AppTheme.label.copyWith(color: AppColors.ink),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            // TODO: Open forgot-password dialog or screen
          },
          child: Text(
            'Forgot Password',
            style: AppTheme.label.copyWith(color: AppColors.crimson),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: EdgeInsets.only(top: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Don't have an account? ", style: AppTheme.subtitle),
          GestureDetector(
            onTap: () {
              // TODO: Navigate to Create Account screen
            },
            child: Text(
              'Create one',
              style: AppTheme.buttonLinks.copyWith(color: AppColors.crimson),
            ),
          ),
        ],
      ),
    );
  }
}
