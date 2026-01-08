import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/featuares/track/controller/track_cubit.dart';

import '../../../core/constance/app_localizations.dart';
import '../../../core/constance/colors.dart';
import '../../../core/network/local/cachHelper.dart';

class TrackComponent extends StatelessWidget {
  const TrackComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocBuilder<TrackCubit, TrackState>(
        builder: (context, state) {
          var cubit = TrackCubit.get(context);

          return Padding(
            padding: const EdgeInsets.all(10.0),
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
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),

                  Text(
                    "${localizer.translate("to")} : ${cubit.trackModel?.data?.complaint?.section}",
                  ),

                  Text(
                    "${localizer.translate("complaint_type")} : ${cubit.trackModel?.data?.complaint?.type}",
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: cubit
                              .statusColor("${cubit.trackModel?.status}")
                              .withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${cubit.trackModel?.status}",
                          style: TextStyle(
                            color: cubit
                                .statusColor("${cubit.trackModel?.status}"),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  cubit.trackModel?.data?.lastAdminNote != null
                      ? Text(
                    "${localizer.translate("note")} : ${cubit.trackModel?.data?.lastAdminNote}",
                  )
                      : const SizedBox(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
