import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/extensions/context_extension.dart';
import '../../core/provider/app_config_provider.dart';
import '../../core/strings/app_strings.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Center(
                  child: Image.asset(
                    provider.isDark
                        ? AppStrings.imgDarkEvently
                        : AppStrings.imgLightEvently,
                    width: context.width * .4,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Image.asset(
                      provider.isDark
                          ? AppStrings.imgDarkOnBoarding1
                          : AppStrings.imgLightOnBoarding1,
                      height: double.infinity,
                    ),
                  ),
                ),
                Text(
                  localizations.personalizeYourExperience,
                  style: context.titleMedium?.copyWith(
                    color: context.colors.onSurface,
                  ),
                ),
                Text(
                  localizations.setupScreenDescription,
                  style: context.bodyLarge,
                ),
                Row(
                  spacing: 8,
                  children: [
                    Text(
                      localizations.language,
                      style: context.labelSmall?.copyWith(
                        color: provider.isDark
                            ? Colors.white
                            : context.colors.primary,
                      ),
                    ),
                    const Spacer(),
                    _selectionShip(
                      child: Text(
                        localizations.english,
                        style: context.bodyMedium?.copyWith(
                          color: provider.isEnglish
                              ? Colors.white
                              : context.colors.primary,
                        ),
                      ),
                      isSelected: provider.isEnglish,
                      context: context,
                      onTap: () {
                        provider.changeLanguage("en");
                      },
                    ),
                    _selectionShip(
                      child: Text(
                        localizations.arabic,
                        style: context.bodyMedium?.copyWith(
                          color: !provider.isEnglish
                              ? Colors.white
                              : context.colors.primary,
                        ),
                      ),
                      isSelected: !provider.isEnglish,
                      context: context,
                      onTap: () {
                        provider.changeLanguage("ar");
                      },
                    ),
                  ],
                ),
                Row(
                  spacing: 8,
                  children: [
                    Text(
                      localizations.theme,
                      style: context.labelSmall?.copyWith(
                        color: provider.isDark
                            ? Colors.white
                            : context.colors.primary,
                      ),
                    ),
                    const Spacer(),
                    _selectionShip(
                      child: Icon(
                        Icons.light_mode,
                        color: !provider.isDark
                            ? context.colors.onPrimary
                            : context.colors.onPrimary,
                      ),
                      isSelected: !provider.isDark,
                      context: context,
                      onTap: () {
                        provider.changeTheme(ThemeMode.light);
                      },
                    ),
                    _selectionShip(
                      child: Icon(
                        Icons.dark_mode,
                        color: provider.isDark
                            ? context.colors.onPrimary
                            : context.colors.primary,
                      ),
                      isSelected: provider.isDark,
                      context: context,
                      onTap: () {
                        provider.changeTheme(ThemeMode.dark);
                      },
                    ),
                  ],
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.onboarding,
                    );
                  },
                  child: Text(localizations.letsStart),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectionShip({
    required Widget child,
    required bool isSelected,
    required Function() onTap,
    required BuildContext context,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.transparent : context.colors.primary,
          ),
        ),
        child: child,
      ),
    );
  }
}
