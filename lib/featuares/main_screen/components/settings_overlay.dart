import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/services/language_and_theme_cubit.dart';
import 'package:shakwa/featuares/main_screen/components/confirm_logout.dart';

import '../../../core/constance/app_localizations.dart';
import '../../../core/constance/colors.dart';
import '../../../core/network/local/cachHelper.dart';
import '../controller/main_cubit.dart';

class SettingsOverlay {

  static void show(BuildContext context) {

    final overlay = Overlay.of(context);
    //final mainCubit = context.read<MainCubit>();
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => entry.remove(),
        child: Stack(
          children: [
            Positioned(
              top: kToolbarHeight + 8,
              left: 8,
              child:  _MenuCard(onClose: () => entry.remove()),

            ),
          ],
        ),
      ),
    );

    overlay.insert(entry);
  }
}

//////////
//////////////
class _MenuCard extends StatelessWidget {
  final VoidCallback onClose;
  const _MenuCard({required this.onClose});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        final cubit = MainCubit.get(context);
        final lacubit = LanguageAndThemeCubit.get(context);


        return Material(
          color: Colors.transparent,
          child: Container(
            width: 220,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: lacubit.isDarkMode? myBlack : Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // الوضع الداكن
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(localizer.translate( 'dark_mode')),
                    Switch(
                      activeColor: myEmerald,
                      value: lacubit.isDarkMode,
                      onChanged: lacubit.changeMode,
                    ),
                  ],
                ),

                // اللغة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(localizer.translate('language') ,style: Theme.of(context).textTheme.bodyMedium,),
                    Switch(
                      activeColor: myEmerald,
                      value: lacubit.isArabic,
                      onChanged: (value) => lacubit.changeLanguage(value),
                    ),
                  ],
                ),

                const Divider(),

                // تسجيل الخروج
                InkWell(
                  onTap: () {
                   ConfirmLogout.show(context: context, onConfirm: (){
                     cubit.logOut(context);
                   });
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.logout, color: Colors.red),
                      const SizedBox(width: 8),
                      Text(
                        cubit.translate(context, 'logout'),
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    )
    ;
  }

  Widget _row(String title, Widget trailing) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          trailing,
        ],
      ),
    );
  }
}

