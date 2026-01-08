import 'package:flutter/material.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/featuares/auth/register_screen.dart';
import 'package:shakwa/featuares/auth/revirefy_screen.dart';
import '../../../core/constance/app_localizations.dart';
import '../../../core/constance/colors.dart';


class QuestionComponent extends StatelessWidget {
  const QuestionComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                localizer.translate("no_account_question"),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              InkWell(
                onTap: () {
                  navigatTo(context: context, page: RegisterScreen());
                },
                child: Text(
                  localizer.translate("create_account"),
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: myGold),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  navigatTo(context: context, page: RevirefyScreen());
                },
                child: Text(
                  localizer.translate("resend_verification_code"),
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: myGold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
