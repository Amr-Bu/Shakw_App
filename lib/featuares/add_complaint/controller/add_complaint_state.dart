part of 'add_complaint_cubit.dart';

@immutable
abstract class AddComplaintState {}

class AddComplaintInitial extends AddComplaintState {}

class ComplaintLoading extends AddComplaintState {}

class FilesPickedSuccess extends AddComplaintState {
  final List<File> files;
  FilesPickedSuccess(this.files);
}

final class AddComplaintLoadingState extends AddComplaintState {}
final class AddComplaintSuccessState extends AddComplaintState {}
final class AddComplaintErrorState extends AddComplaintState {
  final String error;
  AddComplaintErrorState(this.error);
}
