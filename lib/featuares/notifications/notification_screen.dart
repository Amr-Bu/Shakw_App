import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/featuares/main_screen/main_Screen.dart';
import 'package:shakwa/featuares/notifications/component/notification-component.dart';
import 'package:shakwa/featuares/notifications/controller/notification_cubit.dart';

import '../../core/constance/app_localizations.dart';
import '../../core/constance/colors.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key, this.isFromNotification = false});

  bool isFromNotification;

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return PopScope(
      canPop: isFromNotification == false,
      onPopInvokedWithResult: (canPop, result) {
        if (isFromNotification) {
          navigatAndRemove(context: context, page: MainScreen());
        } else {
          Navigator.maybePop(context);
        }
      },
      child: BlocProvider(
        create: (context) => NotificationCubit()..getNotification(),
        child: Directionality(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: myEmerald,
              title: Text(
                localizer.translate("notifications"),
                style: const TextStyle(color: myGold),
              ),
              iconTheme: const IconThemeData(color: myGold),
            ),
            body: BlocBuilder<NotificationCubit, NotificationState>(
              builder: (context, state) {
                var cubit = NotificationCubit.get(context);

                if (state is GetNotificationLoadingState) {
                  return Center(
                    child: CircularProgressIndicator(color: myEmerald),
                  );
                } else if (cubit.notificationModel == null) {
                  return Center(
                    child: Text(
                      localizer.translate("check_internet"),
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: myEmerald),
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      cubit.notificationModel!.data!.isNotEmpty
                          ? Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) =>
                              NotificationComponent(
                                notificationItem:
                                cubit.notificationModel!.data![index],
                              ),
                          separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                          itemCount:
                          cubit.notificationModel!.data!.length,
                        ),
                      )
                          : Center(
                        child: Text(
                          localizer.translate("no_notifications"),
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(color: myEmerald),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
