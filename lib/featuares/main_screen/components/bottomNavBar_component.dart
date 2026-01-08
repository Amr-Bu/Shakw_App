import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/constance/colors.dart';
import 'package:shakwa/featuares/main_screen/components/nav_bar_Item_component.dart';

import '../../../core/constance/app_localizations.dart';
import '../controller/main_cubit.dart';
class BottomNavBarComponent extends StatelessWidget {
  const BottomNavBarComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        var cubit = MainCubit.get(context);
        final localizer = AppLocalizations.of(context);
        final isArabic = Localizations.localeOf(context).languageCode == 'ar';

        return Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: myEmerald,
            ),
            child: Row(
              children: [
                NavBarItemComponent(
                  text:localizer.translate( "home"),
                  icon: Icons.home_filled,
                  isSelected: cubit.currentIndex == 0,
                  onTap: () => cubit.ChangeBottom(0),
                ),
                NavBarItemComponent(
                  text:localizer.translate( "complaints"),
                  icon: Icons.book_rounded,
                  isSelected: cubit.currentIndex == 1,
                  onTap: () => cubit.ChangeBottom(1),
                ),
                NavBarItemComponent(
                  text:localizer.translate( "track"),
                  icon: Icons.search,
                  isSelected: cubit.currentIndex == 2,
                  onTap: () => cubit.ChangeBottom(2),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
