import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/constance/colors.dart';
import 'package:shakwa/core/network/remote/header_constance.dart';
import 'package:shakwa/core/services/language_and_theme_cubit.dart';
import 'package:shakwa/featuares/auth/login%20screen.dart';
import 'package:shakwa/featuares/auth/otp_screen.dart';
import 'package:shakwa/featuares/auth/register_screen.dart';
import 'package:shakwa/featuares/main_screen/controller/main_cubit.dart';
import 'package:shakwa/featuares/main_screen/main_Screen.dart';
import 'core/constance/app_localizations.dart';
import 'core/network/local/cachHelper.dart';
import 'core/network/remote/dioHelper.dart';
import 'core/services/notifications_manager.dart';
import 'core/style/themes.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("🔔 رسالة واردة في الخلفية: ${message.notification?.title}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.init();
  await CacheHelper.init();
  await Firebase.initializeApp();
  await NotificationsManager().initNotifications();
  String? token = await NotificationsManager().getToken();
  print("🔑 FCM Token = $token");
  HeaderConstance.fcmToken = token;
  if (CacheHelper.getData(key: "isDarkMode") == null) {
    CacheHelper.saveData(key: "isDarkMode", value: false);
  }
  print(HeaderConstance.fcmToken);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  Widget startScreen;
  if (CacheHelper.getData(key: "token") != null) {
    HeaderConstance.token = CacheHelper.getData(key: "token");
    startScreen = MainScreen();
  }
  else {
    if (CacheHelper.getData(key: "userID") != null) {
      startScreen = OtpScreen();
    }
    else {
      startScreen = LoginScreen();
    }
  }
  runApp(MyApp(startWidget: startScreen,));
}

class MyApp extends StatelessWidget {
  MyApp({super.key, required this.startWidget});

  Widget startWidget;
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: myWhite,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    return MultiBlocProvider(
      providers:[
        BlocProvider(create: (context)=>LanguageAndThemeCubit()),
      
      BlocProvider(create: (context)=>MainCubit(currentIndex: 0))],
      child: BlocBuilder<LanguageAndThemeCubit, LanguageAndThemeState>(
        builder: (context, state) {
          var cubit = LanguageAndThemeCubit.get(context);
          return Directionality(
            textDirection: cubit.isArabic ? TextDirection.rtl : TextDirection
                .ltr,
            child: MaterialApp(
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              theme: lightTheme,
              darkTheme: darkTheme,
              themeMode: cubit.isDarkMode ? ThemeMode.dark : ThemeMode.light,
              locale: cubit.locale,
              // <-- هذا يتحكم بالـlocale
              supportedLocales: const [Locale('ar'), Locale('en')],
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: MainScreen(),
            ),
          );
        },
      ),
    );
  }
}


