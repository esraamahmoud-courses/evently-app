import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/utils/validators.dart';
import 'package:evently_app/data/firebase/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/context_extension.dart';
import '../../core/strings/app_strings.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _isLoading = false;

  void _onSignInPressed() async {
    if (_isLoading) return;
    if (formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });
      try {
        User? user = await AuthService.signInWithEmailAndPassword(
          _emailController.text,
          _passwordController.text,
        );
        if (!mounted) return;
        if (user!.emailVerified) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              content: Text(context.localizations.loginSuccessfully),
            ),
          );
          Navigator.pushReplacementNamed(context, AppRoutes.home);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(context.localizations.emailNotVerified),
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: context.colors.error,
            content: Text(e.toString()),
          ),
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _signWithGoogle() async {
    try {
      await AuthService.signInWithGoogle();
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text(context.localizations.loginSuccessfully),
        ),
      );
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: context.colors.error,
          content: Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                Center(
                  child: Image.asset(
                    context.provider.isDark
                        ? AppStrings.imgDarkEvently
                        : AppStrings.imgLightEvently,
                    width: context.width * .4,
                  ),
                ),
                48.verticalSpacing,
                Text(
                  context.localizations.loginTitle,
                  style: context.titleLarge?.copyWith(
                    color: context.colors.primary,
                  ),
                ),
                24.verticalSpacing,
                TextFormField(
                  // keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  autovalidateMode: .onUserInteraction,
                  validator: (input) =>
                      Validators.validateEmail(input, context),
                  decoration: InputDecoration(
                    hint: Text(context.localizations.enterYourEmail),
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  autovalidateMode: .onUserInteraction,
                  validator: (input) =>
                      Validators.validatePassword(input, context),
                  decoration: InputDecoration(
                    hint: Text(context.localizations.enterYourPassword),
                    prefixIcon: Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: _obscurePassword
                          ? Icon(Icons.visibility_off_outlined)
                          : Icon(Icons.visibility_outlined),
                      color: context.provider.isDark
                          ? DarkColors().disable
                          : LightColors().disable,
                    ),
                  ),
                ),
                8.verticalSpacing,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.forgetPassword,
                        );
                      },
                      child: Text(
                        context.localizations.forgetPassword,
                        style: context.bodyMedium!.copyWith(
                          fontWeight: .w600,
                          color: context.colors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: context.colors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                48.verticalSpacing,
                FilledButton(
                  onPressed: () {
                    _onSignInPressed();
                  },
                  child: _isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          context.localizations.login,
                          style: context.labelMedium!.copyWith(
                            fontWeight: .w500,
                            color: Colors.white,
                          ),
                        ),
                ),
                32.verticalSpacing,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context.localizations.signupText,
                      style: context.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.signup,
                        );
                      },
                      child: Text(
                        context.localizations.signupButton,
                        style: context.bodyMedium!.copyWith(
                          color: context.colors.primary,
                          fontWeight: .w600,
                        ),
                      ),
                    ),
                  ],
                ),
                32.verticalSpacing,
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: context.provider.isDark
                            ? DarkColors().stroke
                            : LightColors().stroke,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        context.localizations.or,
                        style: context.bodyLarge!.copyWith(
                          color: context.colors.primary,
                          fontWeight: .w500,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: context.provider.isDark
                            ? DarkColors().stroke
                            : LightColors().stroke,
                      ),
                    ),
                  ],
                ),
                24.verticalSpacing,
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: context.provider.isDark
                        ? DarkColors().inputs
                        : LightColors().inputs,
                    side: BorderSide(
                      color: context.provider.isDark
                          ? DarkColors().stroke
                          : LightColors().stroke,
                    ),
                  ),

                  onPressed: () {
                    _signWithGoogle();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 16,
                    children: [
                      Image.asset(AppStrings.imgGoogle, width: 24),
                      Text(
                        context.localizations.loginWithGoogle,
                        style: context.labelSmall!.copyWith(
                          fontWeight: .w500,
                          color: context.colors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
