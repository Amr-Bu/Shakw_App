import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/core/network/local/cachHelper.dart';
import 'package:shakwa/featuares/complaints/complaint_details_screen.dart';
import 'package:shakwa/featuares/complaints/controller/complaints_cubit.dart';
import 'package:shakwa/featuares/complaints/models/complaints_model.dart';
import 'package:shakwa/featuares/edit_complaint/edit_complaint_screen.dart';
import 'package:shakwa/featuares/main_screen/components/confirm_logout.dart';

import '../../../core/constance/app_localizations.dart';
import '../../../core/constance/colors.dart';

class ComplaintItmeComponent extends StatelessWidget {

   ComplaintItmeComponent(
      {super.key, required this.complaints});
   Complaints complaints;
  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocBuilder<ComplaintsCubit, ComplaintsState>(
        builder: (context, state) {
          var cubit = ComplaintsCubit.get(context);
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: InkWell(
              onTap: (){
                navigatTo(context: context, page: ComplaintDetailsScreen(complaint: complaints,));
              },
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
                    Row(
                      children: [
                        Text(
                          "${localizer.translate("complaint_id")}: ${complaints.id}",
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        Spacer(),
                        InkWell(
                            onTap: (){
                              navigatTo(context: context, page: EditComplaintScreen(
                                id: complaints.id,
                                section: complaints.complaint?.section,
                                type: complaints.complaint?.type,
                                description: complaints.complaint?.description,
                                location: complaints.complaint?.location,
                              ));
                            },
                            child: Icon(Icons.edit, size: 22, color: myGold,)),
                        SizedBox(width: screenWidth(context)*0.05,),
                        InkWell(
                            onTap: (){
                              ConfirmLogout.show(context: context, onConfirm: (){
                                 cubit.deleteComplaints(complaints.id);
                              },
                                content: localizer.translate("confirm_delete"),
                                title: localizer.translate("delete_complaint"),

                              );
                            },
                            child: Icon(Icons.delete_outline_sharp, size: 22, color: Colors.red,)),

                      ],
                    ),
                    const SizedBox(height: 6),

                    Text("${localizer.translate("to")}: ${complaints.complaint?.section}"),
                    Text("${localizer.translate("complaint")}: ${complaints.complaint?.type}"),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: cubit.statusColor("${complaints.complaint?.status}").withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "${complaints.complaint?.status}",
                            style: TextStyle(
                              color: cubit.statusColor("${complaints.complaint?.status}"),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                         "${complaints.complaint?.createdAt}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
