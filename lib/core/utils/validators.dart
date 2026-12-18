import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class Validators {
  static String? validateEmail(String? input, BuildContext context) {
    if (input!.isEmpty) {
      return context.localizations.enterYourEmail;
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(input)) {
      return context.localizations.enterValidEmail;
    }
    return null;
  }

  static String? validatePassword(String? input, BuildContext context) {
    if (input!.isEmpty) {
      return context.localizations.enterYourPassword;
    } else if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$')
        .hasMatch(input)) {
      return context.localizations.enterValidPassword;
    }
    return null;
  }

  static String? validateName(String? input, BuildContext context) {
    if (input!.isEmpty) {
      return context.localizations.hintName;
    } else if (!RegExp(r"^[a-zA-Z\u0600-\u06FF\s'-]{2,50}$").hasMatch(input)) {
      return context.localizations.hintName;
    }
    return null;
  }
}
