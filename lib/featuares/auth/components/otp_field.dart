import 'package:flutter/material.dart';
import '../../../core/constance/colors.dart';

class OtpField extends StatelessWidget {
  final TextEditingController controller;

  const OtpField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        maxLength: 5,
        cursorColor: myGold,
        decoration: InputDecoration(
          counterText: "",
          hintText: "-----",
          hintStyle: TextStyle(color: myGold, fontSize: 22, letterSpacing: 10),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: myGold, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: myGold, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: myGold, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        textAlign: TextAlign.center,
        style: TextStyle(
          letterSpacing: 10,
          fontSize: 22,
          color: myGold,
        ),
       validator: (value) {
    if (value == null || value.isEmpty) {
    return 'الرجاء إدخال رمز التحقق';
    }
    // إزالة أي مسافات أو رموز لو موجودة
    String digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 5) {
    return 'رمز التحقق يجب أن يكون مكونًا من 5 أرقام';
    }
    return null;
    },
      ),
    );
  }
}
