part of 'language_and_theme_cubit.dart';

@immutable
sealed class LanguageAndThemeState {}

final class LanguageAndThemeInitial extends LanguageAndThemeState {}

class ChangeModeState extends LanguageAndThemeState {}
class ChangeLanguageState extends LanguageAndThemeState {}