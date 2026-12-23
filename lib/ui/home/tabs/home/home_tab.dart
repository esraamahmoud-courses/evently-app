import 'package:evently_app/ui/home/tabs/home/widgets/header_widget.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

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
        ],
      ),
    );
  }
}
