import 'package:flutter/material.dart';
import 'package:test_ii/app_theme.dart';

class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.white,
      child: Row(children: [Image.asset("assets/icons/IconSearch.svg")],),
      );
  }
}
