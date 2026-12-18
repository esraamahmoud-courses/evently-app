import 'package:evently_app/core/provider/app_config_provider.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/strings/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/firebase/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;
      if (AuthService.isUserLoggedIn()) {
        Navigator.pushReplacementNamed(context, AppRoutes.signup);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.setup);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider appConfigProvider = Provider.of<AppConfigProvider>(
      context,
    );
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: Image.asset(
                      appConfigProvider.isDark
                          ? AppStrings.imgDarkEvently
                          : AppStrings.imgLightEvently,
                    ),
                  ),
                ),
                Image.asset(
                  appConfigProvider.isDark
                      ? AppStrings.imgDarkBranding
                      : AppStrings.imgLightBranding,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
