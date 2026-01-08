import 'package:flutter/material.dart';

import '../../../core/constance/colors.dart';

class TextFormFieldDetailesComponent extends StatelessWidget {
  final String hintText;
  final IconData? icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final int maxLine;

  const TextFormFieldDetailesComponent({
    super.key,
    required this.hintText,
    this.icon,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.maxLine = 1,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: myGold,width: 2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start, // أهم خطوة !!
          children: [

            // الأيقونة
            if (icon != null)
              Padding(
                padding: const EdgeInsets.only(top: 4), // ترفع الأيقونة فوق
                child: Icon(icon, color: myGold),
              ),

            const SizedBox(width: 10),

            // الحقل
            Expanded(
              child: TextFormField(
                maxLines: maxLine,
                controller: controller,
                validator: validator,
                keyboardType: keyboardType,
                cursorColor: myGold,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: TextStyle(color: myGold),
                  border: InputBorder.none,
                  isCollapsed: true, // أهم شي لرفع النص
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
