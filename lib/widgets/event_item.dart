import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/models/event.dart';

class EventItem extends StatelessWidget {
  Event event;
  EventItem(this.event);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size screenSize = MediaQuery.sizeOf(context);
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            "assets/images/${event.category.imageName}.png",
            width: double.infinity,
            height: screenSize.height * 0.25,
            fit: BoxFit.fill,
          ),
        ),
        Container(
          padding: EdgeInsets.all(5),
          margin: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(8),
          ),

          child: Column(
            children: [
              Text(
                "${event.dateTime.day}",
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
              SizedBox(height: 4),
              Text(
                DateFormat("MMM").format(event.dateTime),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 100),
        Positioned(
          bottom: 0,
          width: screenSize.width - 32,

          child: Container(
            padding: EdgeInsets.all(5),
            margin: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(8),
            ),

            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "${event.title}",
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_outline_rounded),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
