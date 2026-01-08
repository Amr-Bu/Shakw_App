import 'package:flutter/material.dart';

import '../constance/colors.dart';

class TextFormFieldComponent extends StatelessWidget {
  final String hintText;
  final IconData? icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final int? maxLine;
  void Function(String)? onFieldSubmitted;
  TextFormFieldComponent({
    super.key,
    required this.hintText,
    this.icon,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.maxLine = 1,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: TextFormField(
        maxLines: maxLine,
        cursorColor: myGold,
        validator: validator,
        keyboardType: keyboardType,
        controller: controller,
        onFieldSubmitted:onFieldSubmitted ,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: myGold),

          hintText: hintText,
          hintStyle: TextStyle(color: myGold),

          // ✔ البوردر الأساسي
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: myGold, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          // ✔ عند التركيز
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: myGold, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          // ✔ بوردر الخطأ
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          // ✔ بوردر الخطأ عند التركيز
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
