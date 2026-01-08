import 'package:flutter/material.dart';
import 'package:shakwa/featuares/notifications/models/notification-model.dart';

import '../../../core/constance/app_localizations.dart';
import '../../../core/constance/colors.dart';
import '../../../core/network/local/cachHelper.dart';

class NotificationComponent extends StatelessWidget {
  NotificationComponent({
    super.key,
    required this.notificationItem,
  });

  Datum notificationItem;

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CacheHelper.getData(key: "isDarkMode")? myBlack : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: myGold.withOpacity(0.6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${localizer.translate("complaint_status_changed")} "
                  "${notificationItem.data?.serialNumber} "
                  "${localizer.translate("to_status")} "
                  "${notificationItem.data?.status}",
            ),
            const SizedBox(height: 10),
            Text("${notificationItem.createdAt}"),
          ],
        ),
      ),
    );
  }
}
