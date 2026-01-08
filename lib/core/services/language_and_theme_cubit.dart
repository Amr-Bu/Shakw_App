import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constance/app_localizations.dart';
import '../../../core/network/local/cachHelper.dart';
part 'language_and_theme_state.dart';

class LanguageAndThemeCubit extends Cubit<LanguageAndThemeState> {
  LanguageAndThemeCubit() : super(LanguageAndThemeInitial()){
    // جلب القيم من الكاش عند الإقلاع
    isDarkMode = CacheHelper.getData(key: 'isDarkMode') ?? false;
    isArabic = CacheHelper.getData(key: 'isArabic') ?? true;

  }
  static LanguageAndThemeCubit get(context) => BlocProvider.of(context);

  bool isDarkMode = false;
  bool isArabic = true;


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


}
