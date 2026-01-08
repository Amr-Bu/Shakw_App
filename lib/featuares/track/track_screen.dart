import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/text_form_field_component.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/core/constance/app_localizations.dart';
import 'package:shakwa/featuares/track/components/track_component.dart';
import 'package:shakwa/featuares/track/controller/track_cubit.dart';

import '../../core/constance/colors.dart';

class TrackScreen extends StatelessWidget {
  TrackScreen({super.key});
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider(
        create: (context) => TrackCubit(),
        child: BlocBuilder<TrackCubit, TrackState>(
          builder: (context, state) {
            searchController.text = "";
            var cubit = TrackCubit.get(context);

            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TextFormFieldComponent(
                      hintText: localizer.translate("enter_reference_number"),
                      controller: searchController,
                      icon: CupertinoIcons.search,
                      onFieldSubmitted: (value) {
                        cubit.trackComplaint(searchController.text);
                      },
                    ),
                    SizedBox(height: screenHeight(context) * 0.1),
                    if (state is TrackLoadingState)
                      Center(child: CircularProgressIndicator(color: myEmerald)),
                    if (state is TrackSuccessState)
                      cubit.trackModel?.data != null
                          ? TrackComponent()
                          : Text(localizer.translate("complaint_not_found")),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
