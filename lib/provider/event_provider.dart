import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_ii/firebase_service.dart';
import 'package:test_ii/models/category.dart';
import 'package:test_ii/models/event.dart';

class EventsProvider with ChangeNotifier {
  List<Event> event = [];
  Category ?selectedCategory;

  Future<void> getEvent() async {
    event = await FirebaseService.getEventFromFirestore(selectedCategory?.id);
    notifyListeners();
  }

  void changeSelectedCategary(Category category) {
    selectedCategory = category;
    notifyListeners();
  }
}
