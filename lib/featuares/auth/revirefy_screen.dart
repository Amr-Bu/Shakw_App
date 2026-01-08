import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/components/button_component.dart';
import '../../core/components/text_form_field_component.dart';
import '../../core/constance/colors.dart';
import '../../core/constance/screen_size.dart';
import '../../core/constance/app_localizations.dart';
import 'controller/auth_cubit.dart';

class RevirefyScreen extends StatelessWidget {
  RevirefyScreen({super.key});
  TextEditingController emailController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: screenHeight(context) * 0.08),
                    Container(
                      height: screenHeight(context) * 0.2,
                      width: screenWidth(context) * 0.4,
                      child: Image(image: AssetImage("assets/images/LS.png")),
                    ),
                    Text(
                      localizer.translate("resend_otp_instruction"),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: screenHeight(context) * 0.05),
                    TextFormFieldComponent(
                      hintText: localizer.translate("email"),
                      controller: emailController,
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizer.translate("please_fill_field");
                        }
                        String pattern =
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                        RegExp regex = RegExp(pattern);
                        if (!regex.hasMatch(value)) {
                          return localizer.translate("invalid_email_format");
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: screenHeight(context) * 0.05),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        var cubit = AuthCubit.get(context);
                        return Column(
                          children: [
                            if (state is ReSendOTPErrorState)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Text(
                                  state.error,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 14,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            if (state is ReSendOTPLoadingState)
                              Center(
                                  child: CircularProgressIndicator(color: myEmerald))
                            else
                              ButtonComponent(
                                text: localizer.translate("send_otp"),
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    cubit.reSendOTP(emailController.text, context);
                                  }
                                },
                              ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: screenHeight(context) * 0.03),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
