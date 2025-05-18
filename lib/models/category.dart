import 'package:flutter/material.dart';

class Category {
  String id;
  String name;
  IconData icon;
  String imageName;
  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageName,
  });
  static List<Category> categories = [
    Category(id: "1", name: "Sport", icon: Icons.sports_basketball_outlined, imageName: "sport"),
    Category(id: "2", name: "Birthday", icon: Icons.cake_outlined, imageName: "Birthday"),
    Category(id: "3", name: "Meeting", icon: Icons.laptop, imageName: "Meeting"),
    Category(id: "4", name: "Gaming", icon: Icons.gamepad_outlined, imageName: "Gaming"),
    Category(id: "5", name: "Eating", icon: Icons.cookie_outlined, imageName: "Eating"),
    Category(id: "6", name: "Holiday", icon: Icons.beach_access_outlined, imageName: "Exhibitions"),
    Category(id: "7", name: "Exhibitions", icon: Icons.museum, imageName: "Exhibitions"),
    Category(id: "8", name: "WorkShop", icon: Icons.build , imageName: "WorkShop"),
    Category(id: "9", name: "BookClub", icon: Icons.library_books , imageName: "BookClub"),
  ];
}
