import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:provider/provider.dart';

import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/provider/app_config_provider.dart';
import '../../../../../data/firebase/auth_service.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 4,
            children: [
              Text(
                context.localizations.welcomeBack,
                style: context.bodyMedium,
              ),
              Text(
                AuthService.userName,
                style: context.labelMedium?.copyWith(
                  fontWeight: .w500,
                  color: context.colors.onSurface,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          isSelected: context.provider.isDark,
          onPressed: () {
            provider.changeTheme(provider.isDark ? .light : .dark);
          },
          icon: Icon(
            context.provider.isDark
                ? IconsaxPlusLinear.moon
                : IconsaxPlusLinear.sun_1,
          ),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: Size.zero,
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            provider.changeLanguage(provider.isEnglish ? "ar" : "en");
          },
          child: Text(
            provider.isEnglish ? "AR" : "EN",
            style: context.bodyMedium?.copyWith(
              fontWeight: .w600,
              color: context.colors.onSecondary,
            ),
          ),
        ),
      ],
    ).paddingSymmetric(16, 24);
  }
}
