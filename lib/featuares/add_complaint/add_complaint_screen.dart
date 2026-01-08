import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/button_component.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/components/text_form_field_component.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/featuares/add_complaint/components/add_file_component.dart';
import 'package:shakwa/featuares/add_complaint/components/text_field_details_complaints.dart';
import 'package:shakwa/featuares/add_complaint/controller/add_complaint_cubit.dart';

import '../../core/constance/app_localizations.dart';
import '../../core/constance/colors.dart';

class AddComplaintScreen extends StatelessWidget {
  final String toWho;
   AddComplaintScreen({super.key,required this.toWho});
  TextEditingController controller =TextEditingController();
  var formKey =GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return BlocProvider(
  create: (context) => AddComplaintCubit(),
  child: BlocConsumer<AddComplaintCubit, AddComplaintState>(
    listener:(context,state){
      if (state is AddComplaintSuccessState){
        navigatPop(context: context);
      }
    },
  builder: (context, state) {
var cubit = AddComplaintCubit.get(context);
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(

        appBar: AppBar(
          backgroundColor: myEmerald,
          title:  Text(localizer.translate("add_complaint"), style: TextStyle(color: myGold)),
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
                   Row(),
                   Text("${localizer.translate("add_title")}${localizer.translate("$toWho")} :",
                   style: Theme.of(context).textTheme.bodyLarge,
                   ),
                   SizedBox(height: screenHeight(context)*0.05,),
                   TextFormFieldComponent(hintText: localizer.translate("natiolnalty_id"), controller:cubit.national_idController  ,icon: Icons.perm_identity,  validator: (value) {
                     if (value == null || value.isEmpty) {
                       return localizer.translate("warning");
                     }
                   },),
                   SizedBox(height: screenHeight(context)*0.02,),
                   TextFormFieldComponent(hintText: localizer.translate("complaint"), controller: cubit.typeController ,icon: Icons.note_add,validator: (value) {
                     if (value == null || value.isEmpty) {
                       return localizer.translate("warning");
                     }
                   }),
                   SizedBox(height: screenHeight(context)*0.02,),
                   TextFormFieldDetailesComponent(hintText: localizer.translate("complaint_explain"), controller: cubit.descriptionController,icon: Icons.description,maxLine: 4,validator: (value) {
                     if (value == null || value.isEmpty) {
                       return localizer.translate("warning");
                     }
                   }),
                   SizedBox(height: screenHeight(context)*0.02,),
                   TextFormFieldComponent(hintText: localizer.translate("location"), controller: cubit.locationController ,icon: Icons.location_on_sharp,validator: (value) {
                     if (value == null || value.isEmpty) {
                       return localizer.translate("warning");
                     }
                   }),
                   SizedBox(height: screenHeight(context)*0.02,),
                   AddFileComponent(),
                   SizedBox(height: screenHeight(context)*0.1,),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Column(
                         children: [
                           if (state is AddComplaintErrorState)
                             Padding(
                               padding: const EdgeInsets.only(bottom: 8.0),
                               child: Text(
                                 state.error,
                                 style: TextStyle(
                                   color: Colors.red,
                                   fontSize: 14,
                                 ),
                                 textAlign: TextAlign.center,
                               ),
                             ),

                           // زر تسجيل الدخول أو اللودينغ
                           if (state is AddComplaintLoadingState)
                             Center(child: CircularProgressIndicator(color: myEmerald))
                           else
                           ButtonComponent(text: localizer.translate("send"), onPressed: (){
                             if(formKey.currentState!.validate()){
                               cubit.addComplaint(section: toWho ,);
                             }
                           }),
                         ],
                       ),
                     ],
                   )
                 ],
              ),
            ),
          ),
        ),
      ),
    );
  },
),
);
  }
}
