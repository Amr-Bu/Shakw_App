import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/featuares/add_complaint/add_complaint_screen.dart';
import 'package:shakwa/featuares/home/components/card_home_component.dart';
import 'package:shakwa/featuares/home/controller/home_cubit.dart';
import 'package:shakwa/featuares/main_screen/controller/main_cubit.dart';
import '../../core/constance/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          var cubit = HomeCubit.getContext(context);
          return Padding(
            padding: EdgeInsetsGeometry.all(8),
            child: GridView.count(crossAxisCount: 2,
              shrinkWrap: true,
              childAspectRatio: 1,
              crossAxisSpacing: 7,
              mainAxisSpacing: 7,
              children: List.generate(cubit.list.length, (index) {
                return CardHomeComponent(
                  name: localizer.translate(cubit.list[index].name),
                  icon: cubit.list[index].icon,
                  function: () {
                    navigatTo(context: context,
                        page: AddComplaintScreen(
                          toWho: cubit.list[index].name,));
                  },
                );
              }),

            ),
          );
        },
      ),
    );
  }
}
