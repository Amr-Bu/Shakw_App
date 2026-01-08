import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/featuares/edit_complaint/controller/edit_cubit.dart';
import 'package:shakwa/featuares/main_screen/main_Screen.dart';

import '../../core/components/button_component.dart';
import '../../core/components/text_form_field_component.dart';
import '../../core/constance/app_localizations.dart';
import '../../core/constance/colors.dart';
import '../../core/constance/screen_size.dart';
import 'component/add_file_component.dart';
import 'component/text_field_details_complaints.dart';

class EditComplaintScreen extends StatelessWidget {
  EditComplaintScreen({
    super.key,
    required this.section,
    required this.type,
    required this.description,
    required this.location,
    required this.id,
  }) {
    typeController.text        = type ?? "";
    descriptionController.text = description ?? "";
    locationController.text    = location ?? "";
  }

  var section;
  var type;
  var description;
  var location;
  var id;

  final TextEditingController typeController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider(
        create: (context) => EditCubit(),
        child: BlocConsumer<EditCubit, EditState>(
          listener: (context, state) {
            if (state is EditComplaintSuccessState) {
              navigatAndRemove(
                context: context,
                page: MainScreen(currentindex: 1),
              );
            }
          },
          builder: (context, state) {
            final cubit = EditCubit.get(context);

            return Scaffold(
              appBar: AppBar(
                backgroundColor: myEmerald,
                title: Text(
                  localizer.translate("complaint_edit"),
                  style: TextStyle(color: myGold),
                ),
                iconTheme: const IconThemeData(color: myGold),
              ),
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(),

                        /// عنوان الجهة
                        Text(
                          "${localizer.translate("add_title")} $section :",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),

                        SizedBox(height: screenHeight(context) * 0.02),

                        /// نوع الشكوى
                        TextFormFieldComponent(
                          hintText: localizer.translate("complaint"),
                          controller: typeController,
                          icon: Icons.note_add,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return localizer.translate("warning");
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: screenHeight(context) * 0.02),

                        /// شرح الشكوى
                        TextFormFieldDetailesComponent(
                          hintText: localizer.translate("complaint_explain"),
                          controller: descriptionController,
                          icon: Icons.description,
                          maxLine: 4,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return localizer.translate("warning");
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: screenHeight(context) * 0.02),

                        /// الموقع
                        TextFormFieldComponent(
                          hintText: localizer.translate("location"),
                          controller: locationController,
                          icon: Icons.location_on_sharp,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return localizer.translate("warning");
                            }
                            return null;
                          },
                        ),

                        SizedBox(height: screenHeight(context) * 0.02),

                        /// إضافة ملفات
                        Text(
                          localizer.translate("add_file"),
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),

                        AddFileComponent(),

                        SizedBox(height: screenHeight(context) * 0.1),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                if (state is EditComplaintErrorState)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Text(
                                      state.error,
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 14,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                if (state is EditComplaintLoadingState)
                                  const CircularProgressIndicator(color: myEmerald)
                                else
                                  ButtonComponent(
                                    text: localizer.translate("complaint_edit"),
                                    onPressed: () {
                                      if (formKey.currentState!.validate()) {
                                        cubit.editComplaint(
                                          typeController.text,
                                          locationController.text,
                                          descriptionController.text,
                                          id,
                                          section,
                                        );
                                      }
                                    },
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
