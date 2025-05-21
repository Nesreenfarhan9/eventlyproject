import 'package:flutter/material.dart';
import 'package:test_ii/Tabs/home/tabs_items.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/models/category.dart';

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
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 16, bottom: 16,top: 16),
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
              length: Category.categories.length,
              child: TabBar(
                isScrollable: true,
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.symmetric(horizontal: 10),
                onTap: (index){
                  currentIndex=index;
                  setState(() {
                    
                  });
                  

                },
                tabs:
                  Category.categories.map(
                      (category) => TabsItems(
                        category: category, 
                        isSelected:
                         currentIndex==
                         Category.categories.indexOf(category,
                         
                      ),
                      selectedBackgroundColor:AppTheme.white ,
                      selectedForgroundColor:AppTheme.primary ,
                      unSelectedForegroundColor:AppTheme.white ,
                      
                      ),
                    ).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
