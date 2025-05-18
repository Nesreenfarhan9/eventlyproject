import 'package:flutter/material.dart';
import 'package:test_ii/widgets/event_item.dart';
import 'package:test_ii/Tabs/home/home_header.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column( children: [ HomeHeader(),
    SizedBox(height: 16,),
    Expanded(child: ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemBuilder:(_,index)=>EventItem(),
      itemCount: 10,
      separatorBuilder: (_, _) =>SizedBox(height: 16,) , ))

    ],
    

    );
  }
}
