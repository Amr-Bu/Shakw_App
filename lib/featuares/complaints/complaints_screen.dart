import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/featuares/complaints/components/complint_itme_component.dart';
import 'package:shakwa/featuares/complaints/controller/complaints_cubit.dart';

import '../../core/constance/app_localizations.dart';
import '../../core/constance/colors.dart';

class ComplaintsScreen extends StatelessWidget {
  const ComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider(
        create: (context) => ComplaintsCubit()..getComplaints(),
        child: BlocBuilder<ComplaintsCubit, ComplaintsState>(
          builder:  (context, state) {
      final cubit = ComplaintsCubit.get(context);

      if (state is GetComplaintsLoadingState) {
      return Center(
      child: CircularProgressIndicator(color: myEmerald),
      );
      }

      final complaints = cubit.complaintsModel?.complaints;

      if (complaints == null || complaints.isEmpty) {
      return Center(
      child: Text(
      localizer.translate("no_complaint_exist"),
      style: Theme.of(context)
          .textTheme
          .bodyLarge
          ?.copyWith(color: myEmerald),
      ),
      );
      }

      return ListView.separated(
      itemCount: complaints.length,
      itemBuilder: (context, index) {
      return ComplaintItmeComponent(
      complaints: complaints[index],
      );
      },
      separatorBuilder: (context, index) => const SizedBox(height: 0),
      );
      },
        ),
      ),
    );
  }
}
