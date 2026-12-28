import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class EventCategory {
  String id;
  String nameEn;
  String nameAr;
  String imageDark;
  String imageLight;
  IconData icon;

  EventCategory(
    this.id,
    this.nameEn,
    this.nameAr,
    this.imageDark,
    this.imageLight,
    this.icon,
  );
}

List<EventCategory> eventCategories = [
  EventCategory(
    "sport",
    "Sport",
    "رياضه",
    "assets/images/dark/Sport.png",
    "assets/images/light/Sport.png",
    IconsaxPlusLinear.weight_1,
  ),

  EventCategory(
    "bookClub",
    "Book Club",
    "نادى الكتاب",
    "assets/images/dark/Book Club.png",
    "assets/images/light/Book Club.png",
    IconsaxPlusLinear.book,
  ),
  EventCategory(
    "birthday",
    "Birthday",
    "عيدميلاد",
    "assets/images/dark/Birthday.png",
    "assets/images/light/Birthday.png",
    IconsaxPlusLinear.cake,
  ),
  EventCategory(
    "meeting",
    "Meeting",
    "اجتماع",
    "assets/images/dark/Meeting.png",
    "assets/images/light/Meeting.png",
    IconsaxPlusLinear.people,
  ),
  EventCategory(
    "exhibition",
    "Exhibition",
    "معرض",
    "assets/images/dark/Exhibition.png",
    "assets/images/light/Exhibition.png",
    IconsaxPlusLinear.gallery,
  ),
];

final Map<String, EventCategory> eventsCategoriesMap = {
  "sport": EventCategory(
    "sport",
    "Sport",
    "رياضه",
    "assets/images/dark/Sport.png",
    "assets/images/light/Sport.png",
    IconsaxPlusLinear.weight_1,
  ),
  "bookClub": EventCategory(
    "bookClub",
    "Book Club",
    "نادى الكتاب",
    "assets/images/dark/Book Club.png",
    "assets/images/light/Book Club.png",
    IconsaxPlusLinear.book,
  ),
  "birthday": EventCategory(
    "birthday",
    "Birthday",
    "عيدميلاد",
    "assets/images/dark/Birthday.png",
    "assets/images/light/Birthday.png",
    IconsaxPlusLinear.cake,
  ),
  "meeting": EventCategory(
    "meeting",
    "Meeting",
    "اجتماع",
    "assets/images/dark/Meeting.png",
    "assets/images/light/Meeting.png",
    IconsaxPlusLinear.people,
  ),
  "exhibition": EventCategory(
    "exhibition",
    "Exhibition",
    "معرض",
    "assets/images/dark/Exhibition.png",
    "assets/images/light/Exhibition.png",
    IconsaxPlusLinear.gallery,
  ),
};
