import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shakwa/featuares/notifications/models/notification-model.dart';

import '../../../core/network/remote/apis_const.dart';
import '../../../core/network/remote/dioHelper.dart';
import '../../../core/network/remote/header_constance.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());
  static NotificationCubit get(context) => BlocProvider.of(context);

  NotificationModel ?notificationModel;
  void getNotification () {
    emit(GetNotificationLoadingState());
    DioHelper.getData(url: ApiConstance.getNotifications
      ,token: HeaderConstance.token,
    ).then((value) {
      if(value.statusCode ==200) {
        print("succes");
        emit(GetNotificationSuccessState());
        print(value.data.toString());

        notificationModel = NotificationModel.fromJson(value.data);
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
      emit(GetNotificationErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }

}
