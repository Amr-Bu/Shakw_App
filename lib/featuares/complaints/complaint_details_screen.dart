import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/button_component.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/featuares/complaints/complaints_screen.dart';
import 'package:shakwa/featuares/complaints/components/notes_component.dart';
import 'package:shakwa/featuares/complaints/components/text_component.dart';
import 'package:shakwa/featuares/complaints/components/attachment_component.dart';
import 'package:shakwa/featuares/complaints/controller/complaints_cubit.dart';
import 'package:shakwa/featuares/complaints/models/complaints_model.dart';
import 'package:shakwa/featuares/edit_complaint/edit_complaint_screen.dart';

import '../../core/constance/app_localizations.dart';
import '../../core/constance/colors.dart';
import '../../core/network/local/cachHelper.dart';
import '../main_screen/components/confirm_logout.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  Complaints complaint;
  ComplaintDetailsScreen({super.key, required this.complaint});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider(
        create: (context) => ComplaintsCubit(),
        child: BlocBuilder<ComplaintsCubit, ComplaintsState>(
          builder: (context, state) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: Scaffold(
                appBar: AppBar(
                  backgroundColor: myEmerald,
                  title:  Text(
                   localizer.translate("complaint_detailes"),
                    style: TextStyle(color: myGold),
                  ),
                  iconTheme: const IconThemeData(color: myGold),
                ),
                body: Builder(
                  builder: (context) {
                    return Padding(
                      padding: const EdgeInsets.all(10),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: CacheHelper.getData(key: "isDarkMode")? myBlack : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: myGold.withOpacity(0.6),
                                ),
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
                                  TextComponent(
                                    title: "${localizer.translate("reference_number")} :",
                                    text:
                                        "${complaint.complaint?.serialNumber}",
                                  ),
                                  TextComponent(
                                    title: "${localizer.translate("to")} :",
                                    text:
                                        "${complaint.complaint?.section}",
                                  ),
                                  TextComponent(
                                    title: "${localizer.translate("complaint")} :",
                                    text:
                                        "${complaint.complaint?.type}",
                                  ),
                                  TextComponent(
                                    title: "${localizer.translate("location")} :",
                                    text:
                                        "${complaint.complaint?.location}",
                                  ),
                                      TextComponent(
                                        title: "${localizer.translate("complaint_hestory")} :",
                                        text:
                                            "${complaint.complaint?.createdAt}",
                                      ),
                                      TextComponent(
                                        title: "${localizer.translate("complaint_status")} :",
                                        text:
                                            "${complaint.complaint?.status}",
                                      ),

                                  TextComponent(
                                    title: "${localizer.translate("complaint_detailes")} :",
                                    text:
                                        "${complaint.complaint?.description}",
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),
                            complaint.lastEmployeeNote!=null?
                            NotesComponent(
                              note:
                                  "${complaint.lastEmployeeNote}",
                            ):SizedBox(),
                            SizedBox(height: 20),
                            AttachmentsComponent(
                              attachments:
                                  complaint.complaint?.attachments ??
                                  [],
                            ),
                            SizedBox(height: 30),
      
                            ButtonComponent(
                              text: localizer.translate("complaint_edit"),
                              onPressed: () {
                                navigatTo(
                                  context: context,
                                  page: EditComplaintScreen(
                                    section:
                                       complaint.complaint?.section,
                                    type:  complaint.complaint?.type,
                                    description: complaint.complaint?.description,
                                    location:  complaint.complaint?.location,
                                    id:  complaint.id,
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
