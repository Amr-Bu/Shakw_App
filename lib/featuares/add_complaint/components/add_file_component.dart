import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/constance/colors.dart';
import '../../../core/constance/app_localizations.dart';
import '../controller/add_complaint_cubit.dart';

class AddFileComponent extends StatelessWidget {
  const AddFileComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocBuilder<AddComplaintCubit, AddComplaintState>(
        builder: (context, state) {
          var cubit = AddComplaintCubit.get(context);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton(
                onPressed: () {
                  cubit.pickFiles();
                },
                child: Text(localizer.translate("choose_files")), // مترجم
                style: ElevatedButton.styleFrom(
                  backgroundColor: myEmerald,
                  foregroundColor: myWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),

              const SizedBox(height: 20),

              if (cubit.selectedFiles.isNotEmpty)
                Column(
                  children: cubit.selectedFiles.map((file) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: myGold),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            file.path.endsWith(".pdf")
                                ? Icons.picture_as_pdf
                                : Icons.image,
                            color: myGold,
                            size: 28,
                          ),
                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              file.path.split('/').last,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              cubit.removeFile(file);
                            },
                            icon: const Icon(Icons.close, color: Colors.red),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
            ],
          );
        },
      ),
    );
  }
}
