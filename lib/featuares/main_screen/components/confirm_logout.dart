import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shakwa/core/constance/colors.dart';

import '../../../core/network/local/cachHelper.dart';

class ConfirmLogout {
  static Future<void> show({
    required BuildContext context,
    required VoidCallback onConfirm,
    String title = "تأكيد تسجيل الخروج",
    String content = "هل أنت متأكد أنك تريد تسجيل الخروج؟",
    String cancelText = "رجوع",
    String confirmText = "تأكيد",
  }) {
    return showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: CacheHelper.getData(key: "isDarkMode")? myBlack : Colors.white,
            title: Text(title, textAlign: TextAlign.start,style: Theme.of(context).textTheme.titleSmall,),
            content: Text(content, textAlign: TextAlign.start,style:Theme.of(context).textTheme.bodyMedium),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            actionsAlignment: MainAxisAlignment.spaceEvenly,
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(cancelText,style: Theme.of(context).textTheme.bodyMedium),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // أغلق الـ Dialog
                  onConfirm(); // نفّذ الإجراء
                },
                child: Text(confirmText,style: TextStyle(color:myGold )),
              ),
            ],
          ),
        );
      },
    );
  }
}
