import 'package:evently_app/core/provider/app_config_provider.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/theme/app_theme.dart';
import 'package:evently_app/ui/forget_password/forget_password.dart';
import 'package:evently_app/ui/home/home_screen.dart';
import 'package:evently_app/ui/login/login_screen.dart';
import 'package:evently_app/ui/manage_event/manage_events_screen.dart';
import 'package:evently_app/ui/onboarding/onboarding_screen.dart';
import 'package:evently_app/ui/setup/setup_screen.dart';
import 'package:evently_app/ui/signup/signup_screen.dart';
import 'package:evently_app/ui/splash/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/l10n/app_localizations.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppConfigProvider>(
      create: (context) => AppConfigProvider(),
      child: Consumer<AppConfigProvider>(
        builder: (context, provider, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Evently App',
          themeMode: provider.themeMode,
          theme: AppTheme(LightColors()).theme,
          darkTheme: AppTheme(DarkColors()).theme,
          localizationsDelegates: [
            AppLocalizations.delegate, // Add this line
            ...GlobalMaterialLocalizations.delegates,
          ],
          locale: provider.isEnglish ? Locale("en") : Locale("ar"),
          supportedLocales: AppLocalizations.supportedLocales,

          routes: {
            AppRoutes.splash: (_) => SplashScreen(),
            AppRoutes.setup: (_) => SetupScreen(),
            AppRoutes.onboarding: (_) => OnboardingScreen(),
            AppRoutes.logIn: (_) => LoginScreen(),
            AppRoutes.signup: (_) => SignupScreen(),
            AppRoutes.home: (_) => HomeScreen(),
            AppRoutes.forgetPassword: (_) => ForgetPassword(),
            AppRoutes.manageEvents: (_) => ManageEventsScreen(),
          },
          initialRoute: AppRoutes.splash,
        ),
      ),
    );
  }
}
