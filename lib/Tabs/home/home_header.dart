import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_ii/Tabs/home/tabs_items.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/models/category.dart';
import 'package:test_ii/provider/event_provider.dart';

class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    EventsProvider eventsProvider = Provider.of<EventsProvider>(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 16, bottom: 16, top: 16),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome Back ✨",
              style: textTheme.bodyMedium?.copyWith(color: AppTheme.white),
            ),
            Text("John Safwat", style: textTheme.displayMedium),
            SizedBox(height: 16),
            DefaultTabController(
              length: Category.categories.length + 1,
              child: TabBar(
                isScrollable: true,
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.symmetric(horizontal: 10),
                onTap: (index) {
                  currentIndex = index;
                  eventsProvider.changeSelectedCategary(
                    Category.categories[index],
                  );
                },
                tabs: [
                  TabsItems(
                    label: "All",
                    icon: Icons.explore_outlined,
                    isSelected: currentIndex == 0,

                    selectedBackgroundColor: AppTheme.white,
                    selectedForgroundColor: AppTheme.primary,
                    unSelectedForegroundColor: AppTheme.white,
                  ),

                  ...Category.categories.map(
                    (category) => TabsItems(
                      label: category.name,
                      icon: category.icon,
                      isSelected:
                          currentIndex ==
                          Category.categories.indexOf(category) + 1,
                      selectedBackgroundColor: AppTheme.white,
                      selectedForgroundColor: AppTheme.primary,
                      unSelectedForegroundColor: AppTheme.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
