import 'package:flutter/material.dart';
import 'package:shakwa/core/constance/colors.dart';

import '../constance/screen_size.dart';

class ButtonComponent extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color color;
  final VoidCallback onPressed;

  const ButtonComponent({
    super.key,
    this.color=myEmerald,
    required this.text,
    required this.onPressed, this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: color,
        //shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        padding: EdgeInsets.symmetric(horizontal: 90, vertical: screenHeight(context)*0.015),

      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if(icon !=null)
            Icon(icon,color: myWhite,),
          if(icon !=null)
            SizedBox(width: screenWidth(context)*0.01,),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
              color: Colors.white,
            ),
          ),


        ],
      ),
    );
  }
}
