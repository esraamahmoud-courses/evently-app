import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/event.dart';

class EventsDatabase {
  static FirebaseFirestore db = FirebaseFirestore.instance;

  static CollectionReference<Event> getCollectionReference() {
    return db
        .collection("event")
        .withConverter(
          fromFirestore: Event.fromFirestore,
          toFirestore: (Event event, options) => event.toFireStore(),
        );
  }

  static Future<void> addEvent(Event event) async {
    var ref = getCollectionReference();
    var doc = ref.doc();
    event.id = doc.id;
    await doc.set(event);
  }

  static Future<List<Event>> getEvents() async {
    var docs = await getCollectionReference().get();
    var event = docs.docs.map((event) => event.data()).toList();
    return event;
  }
}
