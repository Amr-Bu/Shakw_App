part of 'complaints_cubit.dart';

@immutable
sealed class ComplaintsState {}

final class ComplaintsInitial extends ComplaintsState {}

final class GetComplaintsLoadingState extends ComplaintsState {}
final class GetComplaintsSuccessState extends ComplaintsState {}
final class GetComplaintsErrorState extends ComplaintsState {
  final String error;
  GetComplaintsErrorState(this.error);
}


final class GetDetailsComplaintsLoadingState extends ComplaintsState {}
final class GetDetailsComplaintsSuccessState extends ComplaintsState {}
final class GetDetailsComplaintsErrorState extends ComplaintsState {
  final String error;
  GetDetailsComplaintsErrorState(this.error);
}


final class DeleteComplaintsLoadingState extends ComplaintsState {}
final class DeleteComplaintsSuccessState extends ComplaintsState {}
final class DeleteComplaintsErrorState extends ComplaintsState {
  final String error;
  DeleteComplaintsErrorState(this.error);
}