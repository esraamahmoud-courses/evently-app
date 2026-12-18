import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/utils/validators.dart';
import 'package:evently_app/data/firebase/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/context_extension.dart';
import '../../core/strings/app_strings.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _obscurePassword = true;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool _isLoading = false;

  void _onSignUpPressed() async {
    if (_isLoading) return;
    if (formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });
      try {
        User? user = await AuthService.registerUserWithEmailAndPassword(
          _emailController.text,
          _passwordController.text,
          _nameController.text,
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(context.localizations.userCreatedSuccessfully),
          ),
        );
        if (user!.emailVerified) {
          Navigator.pushReplacementNamed(context, AppRoutes.logIn);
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
                  context.localizations.signupTitle,
                  style: context.titleLarge?.copyWith(
                    color: context.colors.primary,
                  ),
                ),
                24.verticalSpacing,
                TextFormField(
                  controller: _nameController,
                  autovalidateMode: .onUserInteraction,
                  validator: (input) => Validators.validateName(input, context),
                  decoration: InputDecoration(
                    hint: Text(context.localizations.hintName),
                    prefixIcon: Icon(Icons.person_2_outlined),
                  ),
                ),

                16.verticalSpacing,
                TextFormField(
                  controller: _emailController,
                  autovalidateMode: .onUserInteraction,
                  validator: (input) =>
                      Validators.validateEmail(input, context),
                  decoration: InputDecoration(
                    hint: Text(context.localizations.hintEmail),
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
                    hint: Text(context.localizations.hintPassword),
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

                16.verticalSpacing,
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _obscurePassword,
                  autovalidateMode: .onUserInteraction,
                  validator: (input) {
                    if (input!.isEmpty) {
                      return context.localizations.hintConfirmPassword;
                    } else if (input != _passwordController.text) {
                      return context.localizations.passwordsNotMatch;
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hint: Text(context.localizations.hintConfirmPassword),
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

                48.verticalSpacing,
                FilledButton(
                  onPressed: () {
                    _onSignUpPressed();
                  },
                  child: _isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          context.localizations.signup,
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
                      context.localizations.alreadyHaveAccount,
                      style: context.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.logIn,
                        );
                      },
                      child: Text(
                        context.localizations.login,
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

                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 16,
                    children: [
                      Image.asset(AppStrings.imgGoogle, width: 24),
                      Text(
                        context.localizations.signupWithGoogle,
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
