import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TextComponent extends StatelessWidget {
   TextComponent({super.key,required this.title,required this.text});
   String title;
   String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$title",style: TextStyle(color: Colors.grey,fontSize: 18),),
          Text("$text",style: Theme.of(context).textTheme.bodyMedium,),
        ],
      ),
    );
  }
}
