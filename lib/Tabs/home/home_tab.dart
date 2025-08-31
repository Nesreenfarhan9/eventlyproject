import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_ii/models/event.dart';
import 'package:test_ii/provider/event_provider.dart';
import 'package:test_ii/widgets/event_item.dart';
import 'package:test_ii/Tabs/home/home_header.dart';

class HomeTab extends StatelessWidget {

  List<Event> event = [];
  @override
  Widget build(BuildContext context) {
   EventsProvider eventsProvider= Provider.of<EventsProvider>(context);
    if (eventsProvider.event.isEmpty) {
    eventsProvider.getEvent();
    }
    return Column(
      children: [
        HomeHeader(),
        SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (_, index) => EventItem(eventsProvider.event[index]),
            itemCount: eventsProvider.event.length,
            separatorBuilder: (_, _) => SizedBox(height: 16),
          ),
        ),
      ],
    );
  }

}
