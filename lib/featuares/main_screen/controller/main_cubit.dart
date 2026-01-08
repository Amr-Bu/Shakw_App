import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shakwa/featuares/auth/login%20screen.dart';
import 'package:shakwa/featuares/complaints/complaints_screen.dart';
import 'package:shakwa/featuares/home/home_screen.dart';
import 'package:shakwa/featuares/track/track_screen.dart';

import '../../../core/constance/app_localizations.dart';
import '../../../core/network/local/cachHelper.dart';
import '../../../core/network/remote/apis_const.dart';
import '../../../core/network/remote/dioHelper.dart';
import '../../../core/network/remote/header_constance.dart';
import '../../../core/services/notifications_manager.dart';
part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit({required this.currentIndex}) : super(MainInitial()) {
    // جلب القيم من الكاش عند الإقلاع
    isDarkMode = CacheHelper.getData(key: 'isDarkMode') ?? false;
    isArabic = CacheHelper.getData(key: 'isArabic') ?? true;
  }

  static MainCubit get(context) => BlocProvider.of(context);

  int currentIndex;
  bool isDarkMode = false;
  bool isArabic = true;

  List<Widget> bottomScreens = [
    HomeScreen(),
    ComplaintsScreen(),
    TrackScreen(),
  ];

  void ChangeBottom(index) {
    currentIndex = index;
    emit(ChangeScreenState());
  }

  /// تغيير الوضع الداكن مع حفظ القيمة في الكاش
  void changeMode(bool value) {
    isDarkMode = value;
    CacheHelper.saveData(key: 'isDarkMode', value: value);
    emit(ChangeModeState());
  }

  /// تغيير اللغة مع حفظ القيمة في الكاش
  void changeLanguage(bool value) {
    isArabic = value;
    CacheHelper.saveData(key: 'isArabic', value: value);
    emit(ChangeLanguageState());
  }

  Locale get locale => isArabic ? const Locale('ar') : const Locale('en');

  // دالة ترجمة من AppLocalizations
  String translate(BuildContext context, String key) {
    return AppLocalizations(locale).translate(key);
  }


  /// تسجيل الخروج (كما عندك)
  void logOut(context) {
    emit(LogOutLoadingState());
    DioHelper.postData(
      url: ApiConstance.logout,
      token: HeaderConstance.token,
    ).then((value) async {
      if (value.statusCode == 200) {
        CacheHelper.removeData(key: "token");
        HeaderConstance.token = "";
        CacheHelper.removeData(key: "userID");
        await NotificationsManager().deleteToken();
        HeaderConstance.fcmToken = await NotificationsManager().getToken();
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
              (Route<dynamic> route) => false,
        );
        emit(LogOutSuccessState());
      }
    }).catchError((e) {
      String errorMessage = "حدث خطأ غير متوقع";
      if (e is DioException) {
        if (e.response != null) {
          errorMessage = e.response?.data["message"] ?? errorMessage;
        } else {
          errorMessage = e.message ?? errorMessage;
        }
      }
      emit(LogOutErrorState(errorMessage));
    });
  }
}

