import 'package:flutter/material.dart';


class TabsItems extends StatelessWidget {
  TabsItems({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.selectedBackgroundColor,
    required this.selectedForgroundColor,
    required this.unSelectedForegroundColor,
  });
  String label;
  IconData icon;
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
            icon,
            color:
                isSelected ? selectedForgroundColor : unSelectedForegroundColor,
          ),
          SizedBox(width: 8),
          Text(
            label,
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
