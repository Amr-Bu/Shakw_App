import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/featuares/complaints/models/complaints_model.dart';
import '../../../core/network/remote/apis_const.dart';
import '../../../core/network/remote/dioHelper.dart';
import '../../../core/network/remote/header_constance.dart';
import '../models/complaint_details_model.dart';

part 'complaints_state.dart';

class ComplaintsCubit extends Cubit<ComplaintsState> {
  ComplaintsCubit() : super(ComplaintsInitial());
  static ComplaintsCubit get(context) => BlocProvider.of(context);
  ComplaintsModel ?complaintsModel ;

  Color statusColor(String status) {
    switch (status) {
      case "pending":
        return Colors.orange;
      case "done":
        return Colors.green;
      case "rejected":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void getComplaints() {
    emit(GetComplaintsLoadingState());
    DioHelper.getData(
      url: ApiConstance.getComplaints,
      token: HeaderConstance.token,
    ).then((value) {
      if (value.statusCode == 200) {
        complaintsModel = ComplaintsModel.fromJson(value.data);
        emit(GetComplaintsSuccessState());
        print("${value.data["status"]}");
        print("${complaintsModel?.status}");
      }
    }).catchError((e) {
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
        } else {
          print("Error1: ${e.message}");
        }
      } else {
        print("Unexpected error: $e");
      }
      emit(GetComplaintsErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }
  ComplaintDetailsModel ?complaiDeatailsModel;

  void getDetailsComplaints(
      var complaintId,
      ) {
    emit(GetDetailsComplaintsLoadingState());
    DioHelper.getData(
      url: ApiConstance.getDetailsComplaint(complaintId),
      token: HeaderConstance.token,
    ).then((value) {
      if (value.statusCode == 200) {
        complaiDeatailsModel = ComplaintDetailsModel.fromJson(value.data);
        emit(GetComplaintsSuccessState());
        print("${value.data["status"]}");
        print("${complaiDeatailsModel?.status}");
      }
    }).catchError((e) {
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
        } else {
          print("Error1: ${e.message}");
        }
      } else {
        print("Unexpected error: $e");
      }
      emit(GetComplaintsErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }

  void deleteComplaints(
      var complaintId,
      ) {
    emit(DeleteComplaintsLoadingState());
    DioHelper.deleteData(
      url: ApiConstance.deleteComplaint(complaintId),
      token: HeaderConstance.token,
    ).then((value) {
      if (value.statusCode == 200) {
        emit(DeleteComplaintsSuccessState());
        getComplaints();
        print("${value.data["message"]}");
      }
    }).catchError((e) {
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
        } else {
          print("Error1: ${e.message}");
        }
      } else {
        print("Unexpected error: $e");
      }
      emit(DeleteComplaintsErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }

}
