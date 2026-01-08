import 'package:flutter/material.dart';

import '../../../core/constance/colors.dart';
import '../../../core/constance/screen_size.dart';
import '../../../core/network/local/cachHelper.dart';

class CardHomeComponent extends StatelessWidget {
 final String name;
 final IconData icon;
 final VoidCallback function;
  const CardHomeComponent({super.key,required this.name,required this.icon,required this.function});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: function,
      child: Container(
        height: screenHeight(context)*0.2,
        width: screenHeight(context)*0.2,
        decoration:  BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border:BoxBorder.fromBorderSide(BorderSide(color: myGold)),
            color:CacheHelper.getData(key: "isDarkMode")? myBlack : Colors.white,
        ),
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center ,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: myEmerald,
                ),
                Icon(icon, size: 28,color: myGold,),
              ],
            ),
            SizedBox(height: 20,),
            Text("$name",style: Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
      ),
    );
  }
}
