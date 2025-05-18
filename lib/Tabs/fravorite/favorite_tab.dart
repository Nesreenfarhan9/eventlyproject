import 'package:flutter/material.dart';
import 'package:test_ii/widgets/default_text_form_field.dart';
import 'package:test_ii/widgets/event_item.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
      child: SafeArea(
        child: Column(
          children: [
            DefaultTextFormField(hintText: "Search for Event",onchanged: (query){},prefixIconImageNamed:'IconSearch' ,),
           
            SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemBuilder: (_, index) => EventItem(),
                itemCount: 10,
                separatorBuilder: (_, _) => SizedBox(height: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
