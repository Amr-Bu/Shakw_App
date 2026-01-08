part of 'main_cubit.dart';

@immutable
sealed class MainState {}

final class MainInitial extends MainState {}

final class ChangeScreenState extends MainState {}

final class LogOutLoadingState extends MainState {}
final class LogOutSuccessState extends MainState {}
final class LogOutErrorState extends MainState {
  final String error;
  LogOutErrorState(this.error);
}

class ChangeModeState extends MainState {}
class ChangeLanguageState extends MainState {}