part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class RegisterLoadingState extends AuthState {}
final class RegisterSuccessState extends AuthState {}
final class RegisterErrorState extends AuthState {
  final String error;
  RegisterErrorState(this.error);
}

final class LoginLoadingState extends AuthState {}
final class LoginSuccessState extends AuthState {}
final class LoginErrorState extends AuthState {
  final String error;
  LoginErrorState(this.error);

}

final class OTPLoadingState extends AuthState {}
final class OTPSuccessState extends AuthState {}
final class OTPErrorState extends AuthState {
  final String error;
  OTPErrorState(this.error);
}

final class ReSendOTPLoadingState extends AuthState {}
final class ReSendOTPSuccessState extends AuthState {}
final class ReSendOTPErrorState extends AuthState {
  final String error;
  ReSendOTPErrorState(this.error);
}


final class SaveFCMTokenLoadingState extends AuthState {}
final class SaveFCMTokenSuccessState extends AuthState {}
final class SaveFCMTokenErrorState extends AuthState {
  final String error;
  SaveFCMTokenErrorState(this.error);

}