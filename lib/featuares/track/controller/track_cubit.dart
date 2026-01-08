import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shakwa/core/network/remote/header_constance.dart';
import 'package:shakwa/featuares/track/models/track_model.dart';

import '../../../core/network/remote/apis_const.dart';
import '../../../core/network/remote/dioHelper.dart';

part 'track_state.dart';

class TrackCubit extends Cubit<TrackState> {
  TrackCubit() : super(TrackInitial());
  static TrackCubit get(context) => BlocProvider.of(context);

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

  TrackModel ?trackModel;
  void trackComplaint (String serialNumber) {
    emit(TrackLoadingState());
    DioHelper.getData(url: ApiConstance.trackComplaint(serialNumber)
      ,token: HeaderConstance.token,
      ).then((value) {
      if(value.statusCode ==200) {
        emit(TrackSuccessState());
        trackModel = TrackModel.fromJson(value.data);
        print(value.data["message"]);
      }
    }).catchError(( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");

        } else {
          print("Error: ${e.error}");
        }
      } else {
        print("Unexpected error: $e");

      }
      emit(TrackErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }
}
