import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/constance/colors.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/featuares/main_screen/components/bottomNavBar_component.dart';
import 'package:shakwa/featuares/main_screen/components/confirm_logout.dart';
import 'package:shakwa/featuares/notifications/notification_screen.dart';

import 'components/settings_overlay.dart';
import 'controller/main_cubit.dart';

class MainScreen extends StatelessWidget {
   MainScreen({super.key,this.currentindex=0});
  int currentindex;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainCubit(currentIndex: currentindex),
      child: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          var cubit = MainCubit.get(context);

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(

              appBar: AppBar(
                backgroundColor: myEmerald,
                leading: SizedBox(
                  height: 20,
                  child: Image.asset("assets/images/LS.png"),
                ),
                actions: [
                  InkWell(child: Stack(
                    children: [
                      CircleAvatar(backgroundColor: Colors.red,
                      radius: 4,
                      ),
                      Icon(Icons.notifications, color: myGold, size: 30),
                    ],
                  ),
                  onTap: (){
                    navigatTo(context: context, page: NotificationScreen());
                  },
                  ),
                  SizedBox(width: screenWidth(context)*0.02,),
                  IconButton(
                    icon: Icon(Icons.more_vert, color: myGold),
                    onPressed: () {
                      SettingsOverlay.show(context);
                    },
                  ),


                ],
              ),

              body: cubit.bottomScreens[cubit.currentIndex],

              bottomNavigationBar: const BottomNavBarComponent(),
            ),
          );
        },
      ),
    );
  }
}
