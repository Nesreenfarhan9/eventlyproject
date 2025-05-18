import 'package:flutter/material.dart';
import 'package:test_ii/Tabs/profile/profile_header.dart';
import 'package:test_ii/app_theme.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
     TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        ProfileHeader(),
       
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
               Spacer(),
                InkWell(
                  onTap: () {},
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    margin: EdgeInsets.only(bottom: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppTheme.red
                      ),
                    child:
                   Row(
                    children: [
                      Icon(Icons.logout_rounded, color: Colors.white),
                      SizedBox(width: 10,),
                      Text("Logout",style:textTheme.titleLarge,)
                      ],),),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
