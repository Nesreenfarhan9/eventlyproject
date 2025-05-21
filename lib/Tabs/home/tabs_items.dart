import 'package:flutter/material.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/models/category.dart';

class TabsItems extends StatelessWidget {
  TabsItems({
    required this.category,
    required this.isSelected,
    required this.selectedBackgroundColor,
    required this.selectedForgroundColor,
    required this.unSelectedForegroundColor,
  });
  Category category;
  bool isSelected;
  Color selectedBackgroundColor;
  Color selectedForgroundColor;
  Color unSelectedForegroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? selectedBackgroundColor : Colors.transparent,

        border:
            isSelected
                ? null
                : Border.all(width: 1, color: unSelectedForegroundColor),
        borderRadius: BorderRadius.circular(46),
      ),
      child: Row(
        children: [
          Icon(
            category.icon,
            color:
                isSelected
                    ? selectedForgroundColor
                    : unSelectedForegroundColor,
          ),
          SizedBox(width: 8),
          Text(
            category.name,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color:
                  isSelected
                      ? selectedForgroundColor
                      : unSelectedForegroundColor,
            ),
          ),
        ],
      ),
    );
  }
}
