import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/network/remote/header_constance.dart';
import 'package:shakwa/featuares/complaints/complaints_screen.dart';

import '../../../core/network/remote/apis_const.dart';
import '../../../core/network/remote/dioHelper.dart';
part 'edit_state.dart';

class EditCubit extends Cubit<EditState> {
  EditCubit() : super(EditInitial());
  static EditCubit get(context) => BlocProvider.of(context);
  List<File> selectedFiles = [];

  Future<void> pickFiles() async {
    emit(ComplaintLoading());

    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
    );

    if (result != null) {
      selectedFiles = result.paths
          .where((path) => path != null)
          .map((path) => File(path!))
          .toList();

      print("عدد الملفات المختارة: ${selectedFiles.length}");

      emit(FilesPickedSuccess(selectedFiles));
    } else {
      emit(AddComplaintInitial());
    }
  }

  void removeFile(File file) {
    selectedFiles.remove(file);
    emit(FilesPickedSuccess(selectedFiles));
  }

  Future<void> editComplaint(
      String type,
      String location,
      String description,
      var complaintId,
      String section,
      ) async  {

    emit(EditComplaintLoadingState());

    try {

      // FormData
      FormData formData = FormData();

      formData.fields.addAll([
        MapEntry("section", section),
        MapEntry("type", type),
        MapEntry("location", location),
        MapEntry("description", description),
      ]);

      for (var file in selectedFiles) {
        formData.files.add(
          MapEntry(
            "attachments[]",
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
          ),
        );
      }


      final response = await DioHelper.postData(
        url: ApiConstance.editComplaint(complaintId),
        data: formData,
        token: HeaderConstance.token
      );

      if (response.statusCode == 200) {
        print("Success Edit Complaint");
        print(response.data);
        emit(EditComplaintSuccessState());
      }

    } catch (e) {
      if (e is DioException) {
        print("Error: ${e.response?.data}");
        emit(EditComplaintErrorState(
            e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
      } else {
        print("Unexpected error: $e");
        emit(EditComplaintErrorState("حدث خطأ غير متوقع"));
      }
    }
  }



}
