import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/strings/app_strings.dart';
import 'package:flutter/material.dart';

import '../../core/extensions/context_extension.dart';
import '../../core/theme/app_colors.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          width: 1,
                          color: context.provider.isDark
                              ? DarkColors().stroke
                              : Colors.transparent,
                        ),
                      ),
                      padding: EdgeInsets.all(8),
                      minimumSize: Size.zero,
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.logIn);
                    },
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: context.provider.isDark
                          ? Colors.white
                          : context.colors.primary,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        context.localizations.forgetPassword,
                        style: context.labelSmall?.copyWith(
                          color: context.colors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              32.verticalSpacing,
              Image.asset(
                context.provider.isDark
                    ? AppStrings.imgDarkForgetPassword
                    : AppStrings.imgLightForgetPassword,
              ),
              40.verticalSpacing,
              FilledButton(
                onPressed: () {},
                child: Text(context.localizations.resetPassword),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
