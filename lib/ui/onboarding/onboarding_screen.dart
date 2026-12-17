import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/extensions/context_extension.dart';
import '../../core/provider/app_config_provider.dart';
import '../../core/strings/app_strings.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final CarouselSliderController _carouselSliderController =
      CarouselSliderController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    List<Map<String, String>> items = [
      {
        "image": provider.isDark
            ? AppStrings.imgDarkOnBoarding2
            : AppStrings.imgLightOnBoarding2,
        "title": "Find Events That Inspire You",
        "description": "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
      },
      {
        "image": provider.isDark
            ? AppStrings.imgDarkOnBoarding3
            : AppStrings.imgLightOnBoarding3,
        "title": "Effortless Event Planning",
        "description": "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
      },
      {
        "image": provider.isDark
            ? AppStrings.imgDarkOnBoarding4
            : AppStrings.imgLightOnBoarding4,
        "title": "Connect with Friends & Share Moments",
        "description": "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.",
      },
    ];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  currentPage > 0
                      ? ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                width: 1,
                                color: provider.isDark
                                    ? DarkColors().stroke
                                    : Colors.transparent,
                              ),
                            ),
                            padding: EdgeInsets.all(8),
                            minimumSize: Size.zero,
                          ),
                          onPressed: () {
                            _carouselSliderController.previousPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: provider.isDark
                                ? Colors.white
                                : context.colors.primary,
                          ),
                        )
                      : (context.width * .12).horizontalSpacing,
                  Image.asset(
                    provider.isDark
                        ? AppStrings.imgDarkEvently
                        : AppStrings.imgLightEvently,
                    width: context.width * .4,
                  ),
                  currentPage < items.length - 1
                      ? ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                width: 1,
                                color: provider.isDark
                                    ? DarkColors().stroke
                                    : Colors.transparent,
                              ),
                            ),
                            padding: EdgeInsets.all(8),
                          ),
                          onPressed: () {
                            _carouselSliderController.animateToPage(
                              items.length - 1,
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Text(
                            AppStrings.skip,
                            style: context.bodyMedium?.copyWith(
                              fontWeight: .w600,
                              color: provider.isDark
                                  ? Colors.white
                                  : context.colors.primary,
                            ),
                          ),
                        )
                      : (context.width * .15).horizontalSpacing,
                ],
              ),
              Expanded(
                child: CarouselSlider.builder(
                  itemCount: items.length,
                  controller: _carouselSliderController,
                  options: CarouselOptions(
                    height: double.infinity,
                    viewportFraction: 1,
                    initialPage: 0,
                    enableInfiniteScroll: false,
                    reverse: false,
                    onPageChanged: (index, reason) =>
                        setState(() => currentPage = index),
                    enlargeCenterPage: true,
                    enlargeFactor: 0.3,
                    scrollDirection: Axis.horizontal,
                  ),
                  itemBuilder: (context, itemIndex, pageViewIndex) {
                    return Center(
                      child: Image.asset(items[itemIndex]["image"]!),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  items.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: currentPage == index ? 20 : 8,
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? context.colors.primary
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              Text(
                items[currentPage]["title"]!,
                style: context.titleMedium?.copyWith(
                  color: context.colors.onSurface,
                ),
              ),
              Text(
                items[currentPage]["description"]!,
                style: context.bodyLarge,
              ),
              FilledButton(
                onPressed: currentPage < items.length - 1
                    ? () {
                        _carouselSliderController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    : () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.logIn,
                        );
                      },
                child: Text(
                  currentPage < items.length - 1
                      ? AppStrings.next
                      : AppStrings.getStarted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
