import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/extensions/widget_extension.dart';
import 'package:evently_app/core/utils/dialog_utils.dart';
import 'package:evently_app/data/firebase/auth_service.dart';
import 'package:evently_app/data/models/event.dart';
import 'package:evently_app/data/models/event_category.dart';
import 'package:evently_app/widgets/categories_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:intl/intl.dart';

import '../../data/firebase/events_database.dart';

class ManageEventsScreen extends StatefulWidget {
  const ManageEventsScreen({super.key});

  @override
  State<ManageEventsScreen> createState() => _ManageEventsScreenState();
}

class _ManageEventsScreenState extends State<ManageEventsScreen> {
  int index = 0;
  EventCategory selectedCategory = eventCategories.first;

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  DateTime? currentDate;
  DateTime? currentTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: context.colors.primary),
        centerTitle: true,
        title: Text(
          context.localizations.addEventTitle,
          style: context.labelSmall?.copyWith(
            color: context.colors.onSurface,
            fontWeight: .w500,
          ),
        ),
      ),
      body: ListView(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              context.provider.isDark
                  ? selectedCategory.imageDark
                  : selectedCategory.imageLight,
            ),
          ).paddingAll(16),
          CategoriesTabBar(
            categories: eventCategories,
            selectedItem: index,
            onClick: (newIndex) {
              setState(() {
                index = newIndex;
                selectedCategory = eventCategories[index];
              });
            },
          ),
          16.verticalSpacing,
          Text(
            context.localizations.addEventFormTitle,
            style: context.bodyLarge?.copyWith(
              fontWeight: .w500,
              color: context.colors.onSurface,
            ),
          ).paddingSymmetric(16, 0),
          8.verticalSpacing,
          TextFormField(
            controller: titleController,
            decoration: InputDecoration(
              hintText: context.localizations.addEventFormTitleHint,
            ),
          ).paddingSymmetric(16, 0),
          16.verticalSpacing,
          Text(
            context.localizations.addEventFormDescription,
            style: context.bodyLarge?.copyWith(
              fontWeight: .w500,
              color: context.colors.onSurface,
            ),
          ).paddingSymmetric(16, 0),
          8.verticalSpacing,
          TextFormField(
            controller: descriptionController,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: context.localizations.addEventFormDescriptionHint,
            ),
          ).paddingSymmetric(16, 0),
          Row(
            spacing: 4,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                IconsaxPlusLinear.calendar_add,
                color: context.colors.primary,
              ),
              Expanded(
                child: Text(
                  context.localizations.eventDate,
                  style: context.bodyLarge?.copyWith(
                    color: context.colors.onSurface,
                    fontWeight: .w500,
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  DateTime? date = await showDatePicker(
                    context: context,
                    initialDate: currentDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(Duration(days: 365)),
                  );
                  currentDate = date ?? currentDate;
                  setState(() {});
                  print(date);
                },
                child: Text(
                  currentDate == null
                      ? context.localizations.chooseDate
                      : DateFormat("d MMM yyyy").format(currentDate!),
                  style: TextStyle().copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: context.colors.primary,
                    decorationThickness: 1.5,
                  ),
                ),
              ),
            ],
          ).paddingSymmetric(16, 0),
          Row(
            spacing: 4,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(IconsaxPlusLinear.clock_1, color: context.colors.primary),
              Expanded(
                child: Text(
                  context.localizations.eventTime,
                  style: context.bodyLarge?.copyWith(
                    color: context.colors.onSurface,
                    fontWeight: .w500,
                  ),
                ),
              ),
              TextButton(
                onPressed: () async {
                  TimeOfDay? time = await showTimePicker(
                    context: context,
                    initialTime: currentTime != null
                        ? TimeOfDay.fromDateTime(currentTime!)
                        : TimeOfDay.now(),
                  );
                  currentTime = DateTime(time!.hour, time!.minute);
                  setState(() {});
                },
                child: Text(
                  currentTime == null
                      ? context.localizations.chooseTime
                      : DateFormat("hh:mm a").format(currentTime!),

                  style: TextStyle().copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: context.colors.primary,
                    decorationThickness: 1.5,
                  ),
                ),
              ),
            ],
          ).paddingSymmetric(16, 0),
          FilledButton(
            onPressed: () {
              DialogUtils.showAlertDialog(
                context,
                title: context.localizations.addEventTitle,
                content: context.localizations.areYouSure,
                posActionTitle: context.localizations.yes,
                posAction: () async {
                  if (currentDate != null &&
                      currentTime != null &&
                      titleController.text.isNotEmpty &&
                      descriptionController.text.isNotEmpty) {
                    try {
                      DialogUtils.showLoading(context);
                      await EventsDatabase.addEvent(
                        Event(
                          "",
                          titleController.text,
                          descriptionController.text,
                          currentDate!,
                          currentTime!,
                          AuthService.userId,
                          selectedCategory.id,
                        ),
                      );
                      DialogUtils.showToast(
                        context,
                        context.localizations.eventCreated,
                        false,
                      );
                      Navigator.pop(context);
                    } catch (e) {
                      DialogUtils.showToast(context, e.toString(), true);
                    } finally {
                      Navigator.pop(context);
                    }
                  }
                },
                negativeActionTitle: context.localizations.no,
              );
              // if (currentDate != null &&
              //     currentTime != null &&
              //     titleController.text.isNotEmpty &&
              //     descriptionController.text.isNotEmpty) {
              //   try {
              //     DialogUtils.showLoading(context);
              //     await EventsDatabase.addEvent(
              //       Event(
              //         "",
              //         titleController.text,
              //         descriptionController.text,
              //         currentDate!,
              //         currentTime!,
              //         AuthService.userId,
              //         selectedCategory.id,
              //       ),
              //     );
              //   } catch (e) {
              //     print(e);
              //   } finally {
              //     Navigator.pop(context);
              //   }
              // }
              // ;
              // if (currentDate != null &&
              //     currentTime != null &&
              //     titleController.text.isNotEmpty &&
              //     descriptionController.text.isNotEmpty) {
              //   showDialog(
              //     context: context,
              //     barrierDismissible: true,
              //     builder: (context) {
              //       return AlertDialog(
              //         title: Text(context.localizations.addEventTitle),
              //         content: Text(context.localizations.areYouSure),
              //         actions: [
              //           TextButton(
              //             onPressed: () async {
              //               try {
              //                 await EventsDatabase.addEvent(
              //                   Event(
              //                     "",
              //                     titleController.text,
              //                     descriptionController.text,
              //                     currentDate!,
              //                     currentTime!,
              //                     AuthService.userId,
              //                     selectedCategory.id,
              //                   ),
              //                 );
              //                 DialogUtils.showToast(
              //                   context,
              //                   context.localizations.eventCreated,
              //                   false,
              //                 );
              //               } catch (e) {
              //                 DialogUtils.showToast(
              //                   context,
              //                   e.toString(),
              //                   true,
              //                 );
              //               } finally {
              //                 Navigator.pop(context);
              //               }
              //
              //               ;
              //             },
              //             child: Text(context.localizations.yes),
              //           ),
              //           TextButton(
              //             onPressed: () {
              //               Navigator.pop(context);
              //             },
              //             child: Text(context.localizations.no),
              //           ),
              //         ],
              //       );
              //     },
              //   );
              // }
            },
            child: Text(
              context.localizations.addEventButton,
              style: context.labelMedium?.copyWith(
                color: context.colors.onPrimary,
              ),
            ),
          ).paddingSymmetric(16, 7),
        ],
      ),
    );
  }
}
