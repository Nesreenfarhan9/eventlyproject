import 'package:flutter/material.dart';
import 'package:test_ii/Tabs/fravorite/favorite_tab.dart';
import 'package:test_ii/Tabs/home/home_tab.dart';
import 'package:test_ii/Tabs/maps/maps_tab.dart';
import 'package:test_ii/Tabs/profile/profile_tab.dart';
import 'package:test_ii/app_theme.dart';
import 'package:test_ii/create_event_screen.dart';
import 'package:test_ii/nav_bar_item.dart';

class HomeScreen extends StatefulWidget {
  static const String routeNamed = "/home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Widget> tabs = [HomeTab(), MapsTab(), FavoriteTab(), ProfileTab()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],

      bottomNavigationBar: BottomAppBar(
        notchMargin: 4,
        shape: CircularNotchedRectangle(),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        padding: EdgeInsets.zero,
        color: AppTheme.primary,
        child: BottomNavigationBar(
          elevation: 0,
          currentIndex: currentIndex,
          onTap: (index) {
            currentIndex = index;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: NavBarItem(imageName: "home"),
              activeIcon: NavBarItem(imageName: "activeHome"),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: NavBarItem(imageName: "map"),
              activeIcon: NavBarItem(imageName: "activeMap"),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: NavBarItem(imageName: "favorite"),
              activeIcon: NavBarItem(imageName: "activeFavorite"),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: NavBarItem(imageName: "profile"),
              activeIcon: NavBarItem(imageName: "activeProfile"),
              label: "",
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(CreateEventScreen.routeNamed);
        },
        child: Icon(Icons.add, size: 40),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
