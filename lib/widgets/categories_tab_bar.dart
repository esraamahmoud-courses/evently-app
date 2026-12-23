import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

import '../data/models/event_category.dart';

class CategoriesTabBar extends StatelessWidget {
  List<EventCategory> categories;
  int selectedItem;
  void Function(int) onClick;

  CategoriesTabBar({
    super.key,
    required this.categories,
    required this.selectedItem,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: TabBar(
        onTap: onClick,
        padding: EdgeInsets.symmetric(horizontal: 16),
        labelPadding: EdgeInsets.only(right: 8),
        dividerHeight: 0,
        indicatorColor: Colors.transparent,
        isScrollable: true,
        tabAlignment: TabAlignment.start,

        tabs: categories.map((category) {
          bool isSelected = selectedItem == categories.indexOf(category);
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            margin: EdgeInsets.zero,
            decoration: BoxDecoration(
              color: isSelected
                  ? context.colors.primary
                  : context.provider.appColors.inputs,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.provider.appColors.stroke),
            ),

            child: Row(
              spacing: 8,
              children: [
                Icon(
                  category.icon,
                  color: isSelected
                      ? context.colors.onPrimary
                      : context.colors.primary,
                ),
                Text(
                  context.provider.isEnglish
                      ? category.nameEn
                      : category.nameAr,
                  style: context.bodyLarge?.copyWith(
                    color: isSelected
                        ? context.colors.onPrimary
                        : context.colors.onSurface,
                    fontWeight: .w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
