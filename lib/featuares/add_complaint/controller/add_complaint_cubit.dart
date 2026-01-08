import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/network/remote/header_constance.dart';

import '../../../core/network/remote/apis_const.dart';
import '../../../core/network/remote/dioHelper.dart';

part 'add_complaint_state.dart';

class AddComplaintCubit extends Cubit<AddComplaintState> {
  AddComplaintCubit() : super(AddComplaintInitial());
  TextEditingController sectionController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController national_idController = TextEditingController();
  static AddComplaintCubit  get(context) => BlocProvider.of(context);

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
  Future<void> addComplaint(
  {required String section,}
      ) async {

    emit(AddComplaintLoadingState());

    try {
      // FormData
      FormData formData = FormData.fromMap({
        "section": "$section",
        "type": typeController.text,
        "location": locationController.text,
        "description": descriptionController.text,
        "national_id": national_idController.text,

        "attachments[]": selectedFiles.isNotEmpty
            ? selectedFiles.map((file) {
          return  MultipartFile.fromFileSync(
            file.path,
            filename: file.path.split("/").last,
          );
        }).toList()
            : [],
      });

      final response = await DioHelper.postData(
        url: ApiConstance.addComplait,
        data: formData,
        token: HeaderConstance.token,
      );

      if (response.statusCode == 200) {
        print("Success Add Complaint");
        emit(AddComplaintSuccessState());

      }

    } catch (e) {
      if (e is DioException) {
        print("Error: ${e.response?.data}");
        emit(AddComplaintErrorState(
            e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
      } else {
        print("Unexpected error: $e");
        emit(AddComplaintErrorState("حدث خطأ غير متوقع"));
      }
    }
  }

}
