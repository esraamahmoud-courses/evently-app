import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  String id;
  String title;
  String description;
  DateTime date;
  DateTime time;
  String ownerID;
  String category;

  Event(
    this.id,
    this.title,
    this.description,
    this.date,
    this.time,
    this.ownerID,
    this.category,
  );

  Map<String, dynamic> toFireStore() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "date": date.microsecondsSinceEpoch,
      "time": time.microsecondsSinceEpoch,
      "ownerID": ownerID,
      "category": category,
    };
  }

  factory Event.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data();
    return Event(
      data?['id'],
      data?['title'],
      data?['description'],
      DateTime.fromMicrosecondsSinceEpoch(data?['date']),
      DateTime.fromMicrosecondsSinceEpoch(data?['time']),
      data?["ownerID"],
      data?["category"],
    );
  }
}
