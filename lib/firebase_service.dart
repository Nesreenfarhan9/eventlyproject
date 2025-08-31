import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:test_ii/models/event.dart';

class FirebaseService {
  static CollectionReference<Event> getEventCollection() => FirebaseFirestore
      .instance
      .collection("events")
      .withConverter<Event>(
        fromFirestore: (docsnapshot, _) => Event.fromJson(docsnapshot.data()!),

        toFirestore: (event, _) => event.toJson(),
      );
  static Future<void> addEventToFirestore(Event event) async {
    CollectionReference<Event> eventsCollection = getEventCollection();
    DocumentReference<Event> doc = eventsCollection.doc();
    event.id = doc.id;
    return doc.set(event);
  }

  static Future<List<Event>> getEventFromFirestore(String? categoryId) async {
    CollectionReference<Event> eventsCollection = getEventCollection();
    QuerySnapshot<Event> querySnapshot = await eventsCollection.orderBy("Timestamp").get();
     return
      querySnapshot.docs
      .map((docsnapshot)=>docsnapshot.data(),).toList();
  }
}
