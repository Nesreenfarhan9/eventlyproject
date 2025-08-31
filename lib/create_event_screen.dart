import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:test_ii/Tabs/home/tabs_items.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/firebase_service.dart';
import 'package:test_ii/models/category.dart';
import 'package:test_ii/models/event.dart';
import 'package:test_ii/provider/event_provider.dart';
import 'package:test_ii/widgets/default_elevated_button.dart';
import 'package:test_ii/widgets/default_text_form_field.dart';

class CreateEventScreen extends StatefulWidget {
  static const String routeNamed = "/create_event";

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  int currentIndex = 0;
  Category selectedCategary = Category.categories.first;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime? selectedDate;
  DateFormat dateFormate = DateFormat("d/M/yyyy");
  TimeOfDay? selectedTime;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text("Create Event")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/images/${selectedCategary.imageName}.png",
                height: MediaQuery.sizeOf(context).height * 0.22,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
          ),

          DefaultTabController(
            length: Category.categories.length,
            child: TabBar(
              isScrollable: true,
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              tabAlignment: TabAlignment.start,
              padding: EdgeInsets.only(left: 6),
              labelPadding: EdgeInsets.symmetric(horizontal: 10),
              onTap: (index) {
                currentIndex = index;
                selectedCategary = Category.categories[currentIndex];
                setState(() {});
              },
              tabs:
                  Category.categories
                      .map(
                        (category) => TabsItems(
                          label: category.name,
                          icon: category.icon,
                          isSelected:
                              currentIndex ==
                              Category.categories.indexOf(category),
                          selectedBackgroundColor: AppTheme.primary,
                          selectedForgroundColor: AppTheme.white,
                          unSelectedForegroundColor: AppTheme.primary,
                        ),
                      )
                      .toList(),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Title", style: textTheme.bodyLarge),
                      SizedBox(height: 10),
                      DefaultTextFormField(
                        hintText: "We Are Going To Play Football",
                        controller: titleController,
                        prefixIconImageNamed: "edit",
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "title cannot be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 8),
                      Text("Description", style: textTheme.bodyLarge),
                      DefaultTextFormField(
                        hintText:
                            "Lorem ipsum dolor sit amet consectetur.\n Vulputate eleifend suscipit eget neque senectus \n a. Nulla at non malesuada odio duis lectus amet\n nisi sit. Risus hac enim maecenas auctor et. At  \n cras massa diam porta facilisi lacus purus. Iaculis  \n eget quis ut amet. Sit ac malesuada nisi quis \n  feugiat.",
                        controller: descriptionController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return " description cannot be empty";
                          }
                          return null;
                        },
                        maxLines: 4,
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/icons/Calendar_Days.svg",
                            height: 24,
                            width: 24,
                            fit: BoxFit.scaleDown,
                          ),

                          SizedBox(width: 8),
                          Text("Event Date", style: textTheme.bodyLarge),
                          Spacer(),

                          InkWell(
                            onTap: () async {
                              DateTime? date = await showDatePicker(
                                context: context,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(
                                  Duration(days: 365),
                                ),
                                initialDate: selectedDate,
                                initialEntryMode:
                                    DatePickerEntryMode.calendarOnly,
                              );
                              if (date != null) {
                                selectedDate = date;
                                setState(() {});
                              }
                            },
                            child: Text(
                              selectedDate == null
                                  ? "Choose Date"
                                  : dateFormate.format(selectedDate!),
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppTheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/icons/time.svg",
                            height: 24,
                            width: 24,
                            fit: BoxFit.scaleDown,
                          ),

                          SizedBox(width: 8),
                          Text("Event Time", style: textTheme.bodyLarge),
                          Spacer(),

                          InkWell(
                            onTap: () async {
                              TimeOfDay? time = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              );
                              if (time != null) {
                                selectedTime = time;
                                setState(() {});
                              }
                            },

                            child: Text(
                              selectedTime == null
                                  ? "Choose Time"
                                  : selectedTime!.format(context),
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppTheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),

                      DefaultElevatedButton(
                        lable: "Add Event",
                        onpressed: createEvent,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void createEvent() {
    if (formKey.currentState!.validate() &&
        selectedDate != null &&
        selectedTime != null) {
      DateTime dateTime = DateTime(
        selectedDate!.year,
        selectedDate!.month,
        selectedDate!.day,
        selectedTime!.hour,
        selectedTime!.minute,
      );

      Event event = Event(
        category: selectedCategary,
        title: titleController.text,
        description: descriptionController.text,
        dateTime: dateTime,
      );
      FirebaseService.addEventToFirestore(event)
          .then((_) {
            Provider.of<EventsProvider>(context,listen: false).getEvent();
            Navigator.of(context).pop();
          })
          .catchError((_) {
            print("failed to creaye event");
          });
    }
  }
}
