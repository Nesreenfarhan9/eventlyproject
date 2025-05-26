import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:test_ii/models/category.dart';

class Event {
  String id;
  Category category;
  String title;
  String description;
  DateTime dateTime;


  Event({
    this.id = '',
    required this.category,
    required this.title,
    required this.description,
    required this.dateTime,
   
  });
  Event.fromJson (Map<String, dynamic>json):this(
    id: json["id"],
    category:Category.categories.firstWhere((category)=>category.id==json["categoryId"]),
    title:json["title"] ,
    description: json["description"],
    dateTime: (json["Timestamp"]as Timestamp).toDate(),
    );
  Map<String, dynamic> toJson() => {
   "id":id,
   "categoryId":category.id,
   "title":title,
   "description":description,
   "Timestamp":Timestamp.fromDate(dateTime),
   
   
   
          
  };
}
