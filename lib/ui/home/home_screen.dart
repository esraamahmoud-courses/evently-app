import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/ui/home/tabs/home/home_tab.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  late List<Widget> taps = [
    HomeTab(),
    Expanded(child: Container(color: context.colors.secondary)),
    Expanded(child: Container(color: context.colors.error)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.surface,
      extendBody: true,
      body: Column(children: [Expanded(child: taps[index])]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.manageEvents);
        },
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        child: BottomNavigationBar(
          backgroundColor: context.provider.isDark
              ? DarkColors().inputs
              : LightColors().inputs,
          selectedItemColor: context.colors.primary,
          unselectedItemColor: context.provider.isDark
              ? DarkColors().disable
              : LightColors().disable,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,

          currentIndex: index,
          onTap: (newIndex) {
            index = newIndex;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(IconsaxPlusLinear.home_2),
              activeIcon: Icon(IconsaxPlusBold.home_2),
              label: context.localizations.home,
            ),
            BottomNavigationBarItem(
              icon: Icon(IconsaxPlusLinear.heart),
              activeIcon: Icon(IconsaxPlusBold.heart),
              label: context.localizations.favourite,
            ),
            BottomNavigationBarItem(
              icon: Icon(IconsaxPlusLinear.user),
              activeIcon: Icon(IconsaxPlusBold.user),
              label: context.localizations.profile,
            ),
          ],
        ),
      ),
    );
  }
}
