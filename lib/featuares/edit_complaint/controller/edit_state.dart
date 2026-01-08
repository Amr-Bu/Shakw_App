part of 'edit_cubit.dart';

@immutable
sealed class EditState {}

final class EditInitial extends EditState {}

class AddComplaintInitial extends EditState {}
class ComplaintLoading extends EditState {}
class FilesPickedSuccess extends EditState {
  final List<File> files;
  FilesPickedSuccess(this.files);
}

final class EditComplaintLoadingState extends EditState {}
final class EditComplaintSuccessState extends EditState {}
final class EditComplaintErrorState extends EditState {
  final String error;
  EditComplaintErrorState(this.error);
}
