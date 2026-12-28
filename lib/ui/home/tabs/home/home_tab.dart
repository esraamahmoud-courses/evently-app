import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:evently_app/ui/home/tabs/home/widgets/header_widget.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:intl/intl.dart';

import '../../../../data/firebase/events_database.dart';
import '../../../../data/models/event.dart';
import '../../../../data/models/event_category.dart';
import '../../../../widgets/categories_tab_bar.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<EventCategory> categories = [
    EventCategory("all", "All", "الكل", "", "", IconsaxPlusBold.category),
    ...eventCategories,
  ];
  int selectedItem = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        spacing: 24,
        children: [
          HeaderWidget(),
          CategoriesTabBar(
            categories: categories,
            selectedItem: selectedItem,
            onClick: (index) {
              setState(() {
                selectedItem = index;
              });
            },
          ),
          Expanded(
            child: FutureBuilder(
              future: EventsDatabase.getEvents(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == .waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: context.colors.primary,
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                } else {
                  List<Event> events = snapshot.data ?? [];
                  return ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) => Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          width: 1,
                          color: context.provider.appColors.stroke,
                        ),
                        image: DecorationImage(
                          image: AssetImage(
                            context.provider.isDark
                                ? eventsCategoriesMap[events[index].category]!
                                      .imageDark
                                : eventsCategoriesMap[events[index].category]!
                                      .imageLight,
                          ),
                        ),
                      ),
                      child: AspectRatio(
                        aspectRatio: 312 / 170,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: context.colors.surface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  width: 1,
                                  color: context.provider.appColors.stroke,
                                ),
                              ),

                              child: Text(
                                DateFormat("d MMM").format(events[index].date),
                                style: context.bodyLarge?.copyWith(
                                  fontWeight: .w600,
                                  color: context.colors.primary,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: context.colors.surface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  width: 1,
                                  color: context.provider.appColors.stroke,
                                ),
                              ),

                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    events[index].title,
                                    style: context.bodyLarge?.copyWith(
                                      fontWeight: .w600,
                                      color: context.colors.primary,
                                    ),
                                  ),

                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(IconsaxPlusLinear.heart),
                                    color: context.colors.primary,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    separatorBuilder: (_, _) => 16.verticalSpacing,
                    itemCount: events.length,
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
