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

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .start,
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
                child: Image.asset(
                  provider.isDark
                      ? AppStrings.imgDarkOnBoarding1
                      : AppStrings.imgLightOnBoarding1,
                  height: double.infinity,
                ),
              ),
              Text(
                AppStrings.setupScreenTitle,
                style: context.titleMedium?.copyWith(
                  color: context.colors.onSurface,
                ),
              ),
              Text(AppStrings.setupScreenDescription, style: context.bodyLarge),
              Row(
                spacing: 8,
                children: [
                  Text(
                    AppStrings.language,
                    style: context.labelSmall?.copyWith(
                      color: provider.isDark
                          ? Colors.white
                          : context.colors.primary,
                    ),
                  ),
                  Spacer(),
                  _selectionShip(
                    child: Text(
                      AppStrings.english,
                      style: context.bodyMedium?.copyWith(
                        color: !provider.isDark
                            ? context.colors.onPrimary
                            : !provider.isDark
                            ? context.colors.onPrimary
                            : context.colors.onPrimary,
                      ),
                    ),
                    isSelected: true,
                    context: context,
                    onTap: () {},
                  ),
                  _selectionShip(
                    child: Text(
                      AppStrings.arabic,
                      style: context.bodyMedium?.copyWith(
                        color: provider.isDark
                            ? context.colors.onPrimary
                            : provider.isDark
                            ? context.colors.onPrimary
                            : context.colors.primary,
                      ),
                    ),
                    isSelected: false,
                    context: context,
                    onTap: () {},
                  ),
                ],
              ),
              Row(
                spacing: 8,
                children: [
                  Text(
                    AppStrings.theme,
                    style: context.labelSmall?.copyWith(
                      color: provider.isDark
                          ? Colors.white
                          : context.colors.primary,
                    ),
                  ),
                  Spacer(),
                  _selectionShip(
                    child: Icon(
                      Icons.light_mode,
                      color: !provider.isDark
                          ? context.colors.onPrimary
                          : !provider.isDark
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
                          : provider.isDark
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
              FilledButton(onPressed: () {}, child: Text(AppStrings.letStart)),
            ],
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
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
/* SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  spacing: 16,
                  children: [
                    Image.asset(
                      appConfigProvider.isDark
                          ? AppStrings.imgDarkEvently
                          : AppStrings.imgLightEvently,
                      width: size.width * .4,
                    ),
                    Image.asset(
                      appConfigProvider.isDark
                          ? AppStrings.imgDarkOnBoarding1
                          : AppStrings.imgLightOnBoarding1,
                    ),
                    Text(
                      AppStrings.setupScreenTitle,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      AppStrings.setupScreenDescription,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.language,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          spacing: 8,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .primary,
                                foregroundColor: Theme.of(context)
                                    .colorScheme
                                    .onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: () {
                                appConfigProvider.changeTheme(ThemeMode.light);
                              },
                              child: Text(
                                AppStrings.english,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .primary,
                                foregroundColor: Theme.of(context)
                                    .colorScheme
                                    .onPrimary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: () {
                                appConfigProvider.changeTheme(ThemeMode.dark);
                              },
                              child: Text(
                                AppStrings.arabic,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.theme,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            spacing: 8,
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context)
                                      .colorScheme
                                      .primary,
                                  foregroundColor: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                onPressed: () {
                                  appConfigProvider.changeTheme(
                                    ThemeMode.light,
                                  );
                                },
                                child: Icon(Icons.light_mode),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context)
                                      .colorScheme
                                      .primary,
                                  foregroundColor: Theme.of(context)
                                      .colorScheme
                                      .onPrimary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                onPressed: () {
                                  appConfigProvider.changeTheme(ThemeMode.dark);
                                },
                                child: Icon(Icons.dark_mode),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(context)
                            .colorScheme
                            .onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),

                      onPressed: () {},
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(AppStrings.letStart),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
* */
