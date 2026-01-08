
class ApiConstance{
  static const String basUrl="http://10.122.85.107:8000/api/";
  static const String basUrlImage="http://10.122.85.107:8000/storage/";
  static String urlImage(String? path)=>"${basUrlImage}$path";
  static const String login="${basUrl}citizen/login";
  static const String register="${basUrl}citizen/register";
  static const String verifyOTP="${basUrl}citizen/verify-otp";
  static const String reSendOTP="${basUrl}citizen/resend-otp";
  static const String logout="${basUrl}citizen/logout";
  static const String addComplait="${basUrl}citizen/complaints/store";
  static const String getComplaints="${basUrl}citizen/complaints/list";
  static String editComplaint(int? id)=>"${basUrl}citizen/complaints/put/$id";
  static String getDetailsComplaint(int? id)=>"${basUrl}citizen/complaints/details/$id";
  static String deleteComplaint(int? id)=>"${basUrl}citizen/complaints/delete/$id";
  static const String saveFCMt="${basUrl}save-fcm-token";
  static String trackComplaint(String? serialNumber)=>"${basUrl}citizen/complaints/track/$serialNumber";
  static const String getNotifications="${basUrl}citizen/notifications";
 }