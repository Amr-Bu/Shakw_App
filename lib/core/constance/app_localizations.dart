import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'ar': {
      "home": "الصفحة الرئيسية",
      "dark_mode": "الوضع الداكن",
      "language": "العربية",
      "logout": "تسجيل الخروج",
      "complaints": "الشكاوى",
      "track": "تتبع شكوى",
      "electricity_ministry": "وزارة الكهرباء",
      "water_ministry": "وزارة المياه",
      "telecom_ministry": "وزارة الاتصالات",
      "health_ministry": "وزارة الصحة",
      "education_ministry": "وزارة التربية",
      "add_complaint": "تقديم شكوى",
      "add_title": "شكوى مقدمة إلى ",
      "natiolnalty_id": "الرقم الوطني",
      "complaint": "الشكوى",
      "complaint_explain": "شرح الشكوى",
      "location": "الموقع",
      "add_file": "إضافة ملف",
      "send": "إرسال",
      "warning": "الرجاء ملئ هذا الحقل",
      "no_complaint_exist": "لا يوجد شكاوى حالياً",
      "complaint_id": "رقم الشكوى",
      "confirm_delete": "هل أنت متأكد منحذف هذه الشكوى ؟",
      "delete_complaint": "حذف شكوى",
      "to": "الجهة",
      "complaint_detailes": "تفاصيل الشكوى",
      "reference_number": "الرقم المرجعي",
      "complaint_hestory": "تاريخ الشكوى",
      "complaint_status": "حالة الشكوى",
      "complaint_edit": "تعديل الشكوى",
      "complaint_notes": "ملاحظات عن الشكوى",
      "attachments": "المرفقات",
      "no_attachments": "لا يوجد مرفقات",
      "complaint_status_changed": "تم تغيير حالة الشكوى ذات الرقم",
      "to_status": "إلى",
      "notifications": "الإشعارات",
      "check_internet": "تحقق من اتصالك بالإنترنت!",
      "no_notifications": "لا توجد إشعارات حالياً",
      "complaint_type": "نوع الشكوى",
      "note": "ملاحظة",
      "enter_reference_number": "ضع الرقم المرجعي",
      "complaint_not_found": "الشكوى غير موجودة",
      "confirm_logout": "تأكيد تسجيل الخروج",
      "are_you_sure_logout": "هل أنت متأكد أنك تريد تسجيل الخروج؟",
      "back": "رجوع",
      "confirm": "تأكيد",
      "choose_files": "اختيار ملفات",
      "welcome_text": "أهلاً وسهلاً بك في تطبيق \n             شكاوي",
      "email": "البريد الإلكتروني",
      "password": "كلمة المرور",
      "fill_field": "الرجاء ملء الحقل",
      "invalid_email":
          "الرجاء إدخال بريد إلكتروني صحيح (e.g., example@example.com)",
      "password_length": "كلمة المرور يجب أن تكون 6 محارف على الأقل",
      "login": "تسجيل الدخول",
      "enter_info_text": "قم بإدخال المعلومات التالية",
      "full_name": "الاسم الثلاثي",
      "phone_number": "رقم الموبايل",
      "phone_start": "الرقم يجب أن يبدأ بـ +963",
      "phone_invalid": "رقم الموبايل غير صحيح",
      "register_account": "تسجيل الحساب",
      "no_account_question": "لا تمتلك حساب ؟ ",
      "create_account": "إنشاء حساب ",
      "resend_verification_code": "إعادة إرسال رمز التحقق",
      "otp_instruction":
          "قم بإدخال رمز OTP الذي قمنا بإرساله على بريدك الإلكتروني",
      "resend_otp_instruction":
          "قم بإدخال البريد الإلكتروني لإعادة إرسال رمز التحقق",
      "please_fill_field": "الرجاء ملء الحقل",
      "invalid_email_format":
          "الرجاء إدخال بريد إلكتروني مثل (e.g., example@example.com)",
      "send_otp": "إرسال رمز التحقق",
    },
    'en': {
      "home": "Home",
      "dark_mode": "Dark Mode",
      "language": "English",
      "logout": "Logout",
      "complaints": "Complaints",
      "track": "Track Complaint",

      "electricity_ministry": "Electricity Ministry",
      "water_ministry": "Water Ministry",
      "telecom_ministry": "Telecommunications \n           Ministry",
      "health_ministry": "Health Ministry",
      "education_ministry": "Education Ministry",

      "add_complaint": "Submit Complaint",
      "add_title": "Complaint submitted to ",
      "natiolnalty_id": "National ID",
      "complaint": "Complaint",
      "complaint_explain": "Complaint Description",
      "location": "Location",
      "add_file": "Add File",
      "send": "Send",
      "warning": "Please fill out this field",

      "no_complaint_exist": "No complaints available",
      "complaint_id": "Complaint ID",
      "confirm_delete": "Are you sure you want to delete this complaint?",
      "delete_complaint": "Delete Complaint",
      "to": "To",
      "complaint_detailes": "Complaint Details",
      "reference_number": "Reference Number",
      "complaint_hestory": "Complaint History",
      "complaint_status": "Complaint Status",
      "complaint_edit": "Edit Complaint",
      "complaint_notes": "Complaint Notes",
      "attachments": "Attachments",
      "no_attachments": "No attachments",
      "complaint_status_changed": "The status of complaint number",
      "to_status": "to",
      "notifications": "Notifications",
      "check_internet": "Check your internet connection!",
      "no_notifications": "There are no notifications currently",
      "complaint_type": "Complaint Type",
      "note": "Note",
      "enter_reference_number": "Enter Reference Number",
      "complaint_not_found": "Complaint not found",
      "confirm_logout": "Confirm Logout",
      "are_you_sure_logout": "Are you sure you want to logout?",
      "back": "Back",
      "confirm": "Confirm",
      "choose_files": "Choose Files",
      "welcome_text": "Welcome to the Shakawi App",
      "email": "Email",
      "password": "Password",
      "fill_field": "Please fill this field",
      "invalid_email": "Please enter a valid email (e.g., example@example.com)",
      "password_length": "Password must be at least 6 characters",
      "login": "Login",
      "enter_info_text": "Please enter the following information",
      "full_name": "Full Name",
      "phone_number": "Phone Number",
      "phone_start": "Phone number must start with +963",
      "phone_invalid": "Invalid phone number",
      "register_account": "Register Account",
      "no_account_question": "Don't have an account? ",
      "create_account": "Create Account",
      "resend_verification_code": "Resend verification code",
      "otp_instruction": "Enter the OTP we sent to your email",
      "resend_otp_instruction":
          "Enter your email to resend the verification code",
      "please_fill_field": "Please fill this field",
      "invalid_email_format":
          "Please enter a valid email like (e.g., example@example.com)",
      "send_otp": "Send OTP",
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
