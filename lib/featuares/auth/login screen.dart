import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/components/button_component.dart';
import 'package:shakwa/core/components/navigator.dart';
import 'package:shakwa/core/components/text_button.dart';
import 'package:shakwa/core/components/text_form_field_component.dart';
import 'package:shakwa/core/constance/colors.dart';
import 'package:shakwa/core/constance/screen_size.dart';
import 'package:shakwa/featuares/auth/components/question_component.dart';
import 'package:shakwa/featuares/main_screen/main_Screen.dart';

import 'controller/auth_cubit.dart';
import '../../core/constance/app_localizations.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController emailController = TextEditingController();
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
                      localizer.translate("welcome_text"),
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
                      hintText: localizer.translate("password"),
                      controller: passwordController,
                      icon: Icons.password_outlined,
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
                            if (state is LoginErrorState)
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
                            if (state is LoginLoadingState)
                              Center(child: CircularProgressIndicator(color: myEmerald))
                            else
                              ButtonComponent(
                                text: localizer.translate("login"),
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    cubit.login(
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
                    SizedBox(height: screenHeight(context) * 0.03),
                    QuestionComponent(),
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
