import 'package:flutter/material.dart';
import 'package:test_ii/app_theme.dart';

class ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
     TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64)),
      ),

      child: SafeArea(
        child: Row(
          children: [
            Image.asset("assets/images/route.png",height: MediaQuery.sizeOf(context).height*0.12,),
            SizedBox(width: 16,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("John Safwat", style: textTheme.displayMedium?.copyWith(color: AppTheme.white)),
                SizedBox(height: 8,),
                Text("johnsafwat.route@gmail.\ncom",style: textTheme.bodyLarge?.copyWith(color: AppTheme.white)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
