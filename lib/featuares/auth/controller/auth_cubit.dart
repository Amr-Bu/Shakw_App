import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shakwa/featuares/auth/otp_screen.dart';
import 'package:shakwa/featuares/main_screen/main_Screen.dart';

import '../../../core/components/navigator.dart';
import '../../../core/network/local/cachHelper.dart';
import '../../../core/network/remote/apis_const.dart';
import '../../../core/network/remote/dioHelper.dart';
import '../../../core/network/remote/header_constance.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  static AuthCubit get(context) => BlocProvider.of(context);


  void login (String email,String password,context) {
    emit(LoginLoadingState());

    DioHelper.postData(url: ApiConstance.login
        ,data: {
          "email":"$email",
          "password":"$password"
        }).then((value) {
      print('success1');
      if(value.statusCode ==200) {
        print('success');
        emit(LoginSuccessState());
        print(value.data["token"]);
        CacheHelper.saveData(key: "token", value:"${value.data["token"]}" ).then((valuee){
          if(valuee){
            HeaderConstance.token = value.data["token"];
            sendFcmToken(HeaderConstance.fcmToken);
            navigatTo(context: context, page: MainScreen());
          }
        });
      }
    }).catchError(( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          //  ShowTaost(msg:"الرجاء التأكد من صحة الايميل و كلمة السر", state: ToastState.ERORR);
        } else {
          print("Error: ${e.error}");
          //  ShowTaost(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        //  ShowTaost(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(LoginErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }

  void register (String name,String phone,String email,String password,context) {
    emit(RegisterLoadingState());
    DioHelper.postData(url: ApiConstance.register
        ,data: {
          "name":"$name",
          "phone":"$phone",
          "email":"$email",
          "password":"$password",
        }).then((value) {
      print('success1');
      if(value.statusCode ==201) {
        print('success');
        emit(RegisterSuccessState());
        print(value.data["message"]);
         navigatTo(context: context, page: OtpScreen());
         CacheHelper.saveData(key: "userID", value: "${value.data["user_id"]}");
        // CacheHelper.saveData(key: "token", value:"${value.data["token"]}" ).then((valuee){
        //   if(valuee){
        //     HeaderConstance.token = value.data["token"];
        //   }
        // });
      }
    }).catchError(( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          //  ShowTaost(msg:"الرجاء التأكد من صحة الايميل و كلمة السر", state: ToastState.ERORR);
        } else {
          print("Error1: ${e.message}");
          //  ShowTaost(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        //  ShowTaost(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(RegisterErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }

  void verifyOTP (int otp,int userID,context) {
    emit(OTPLoadingState());

    DioHelper.postData(url: ApiConstance.verifyOTP
        ,data: {
          "otp_code":"$otp",
          "user_id":"$userID"
        }).then((value) {
      print('success1');

      if(value.statusCode ==200) {
        print('success');
        emit(OTPSuccessState());
        print(value.data["message"]);
        CacheHelper.saveData(key: "token", value:"${value.data["token"]}" );
        HeaderConstance.token=value.data["token"];
       navigatTo(context: context, page: MainScreen());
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
      emit(OTPErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }

  void reSendOTP (String email,context) {
    emit(ReSendOTPLoadingState());
    DioHelper.postData(url: ApiConstance.reSendOTP
        ,data: {
          "email":"$email",
        }).then((value) {
      print('success1');
      if(value.statusCode ==200) {
        print('success');
        emit(ReSendOTPSuccessState());
        print(value.data["message"]);
        if(value.data["status"]) {
          navigatTo(context: context, page: OtpScreen());
        }
      }
    }).catchError(( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          //  ShowTaost(msg:"الرجاء التأكد من صحة الايميل و كلمة السر", state: ToastState.ERORR);
        } else {
          print("Error1: ${e.message}");
          //  ShowTaost(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        //  ShowTaost(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(ReSendOTPErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }

  void sendFcmToken (String ?fcmToken) {
    emit(SaveFCMTokenLoadingState());

    DioHelper.postData(url: ApiConstance.saveFCMt,
        token: HeaderConstance.token
        ,data: {
          "fcm_token":"$fcmToken",
        }).then((value) {
      print('success1');
      if(value.statusCode ==200) {
        print('success');
        emit(SaveFCMTokenSuccessState());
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
      emit(SaveFCMTokenErrorState(e.response?.data["message"] ?? "حدث خطأ غير متوقع"));
    });
  }
}
