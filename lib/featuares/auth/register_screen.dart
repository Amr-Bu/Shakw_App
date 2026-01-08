import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/button_component.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/components/text_form_field_component.dart';
import 'package:shakwa/core/constance/colors.dart';
import 'package:shakwa/featuares/auth/controller/auth_cubit.dart';
import 'package:shakwa/featuares/auth/otp_screen.dart';
import '../../core/constance/screen_size.dart';
import '../../core/constance/app_localizations.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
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
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    SizedBox(height: screenHeight(context) * 0.06),
                    Container(
                      height: screenHeight(context) * 0.2,
                      width: screenWidth(context) * 0.4,
                      child: Image(image: AssetImage("assets/images/LS.png")),
                    ),
                    Text(
                      localizer.translate("enter_info_text"),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: screenHeight(context) * 0.03),
                    TextFormFieldComponent(
                      hintText: localizer.translate("email"),
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizer.translate("fill_field");
                        }
                        String pattern =
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                        RegExp regex = RegExp(pattern);
                        if (!regex.hasMatch(value)) {
                          return localizer.translate("invalid_email");
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: screenHeight(context) * 0.03),
                    TextFormFieldComponent(
                      hintText: localizer.translate("full_name"),
                      controller: nameController,
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizer.translate("fill_field");
                        }
                        if (value.trim().length < 6) {
                          return localizer.translate("name_length");
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: screenHeight(context) * 0.03),
                    TextFormFieldComponent(
                      hintText: localizer.translate("phone_number"),
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizer.translate("fill_field");
                        }
                        if (!value.startsWith('+963')) {
                          return localizer.translate("phone_start");
                        }
                        if (value.length < 13) {
                          return localizer.translate("phone_invalid");
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: screenHeight(context) * 0.03),
                    TextFormFieldComponent(
                      hintText: localizer.translate("password"),
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return localizer.translate("fill_field");
                        }
                        if (value.length < 6) {
                          return localizer.translate("password_length");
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
                            if (state is RegisterErrorState)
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
                            if (state is RegisterLoadingState)
                              Center(
                                child: CircularProgressIndicator(
                                  color: myEmerald,
                                ),
                              )
                            else
                              ButtonComponent(
                                text: localizer.translate("register_account"),
                                onPressed: () {
                                  if(formKey.currentState!.validate()) {
                                    cubit.register(
                                      nameController.text,
                                      phoneController.text,
                                      emailController.text,
                                      passwordController.text,
                                      context,
                                    );
                                  }
                                },
                              ),
                          ],
                        );
                      },
                    ),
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
