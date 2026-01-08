import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shakwa/core/network/local/cachHelper.dart';
import 'package:shakwa/featuares/auth/components/otp_field.dart';
import 'package:shakwa/featuares/auth/controller/auth_cubit.dart';
import 'package:shakwa/featuares/auth/login%20screen.dart';
import 'package:shakwa/featuares/auth/revirefy_screen.dart';

import '../../core/components/button_component.dart';
import '../../core/components/navigator.dart';
import '../../core/constance/colors.dart';
import '../../core/constance/screen_size.dart';
import '../../core/constance/app_localizations.dart';

class OtpScreen extends StatelessWidget {
  OtpScreen({super.key});
  TextEditingController otpController = TextEditingController();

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
                    localizer.translate("otp_instruction"),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  SizedBox(height: screenHeight(context) * 0.05),
                  OtpField(controller: otpController),
                  SizedBox(height: screenHeight(context) * 0.2),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      var cubit = AuthCubit.get(context);
                      return Column(
                        children: [
                          if (state is OTPErrorState)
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
                          if (state is OTPLoadingState)
                            Center(child: CircularProgressIndicator(color: myEmerald))
                          else
                            ButtonComponent(
                              text: localizer.translate("confirm"),
                              onPressed: () {
                                cubit.verifyOTP(
                                  int.parse(otpController.text),
                                  int.parse(CacheHelper.getData(key: "userID")),
                                  context,
                                );
                              },
                            ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: screenHeight(context) * 0.03),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          navigatTo(context: context, page: RevirefyScreen());
                        },
                        child: Text(
                          localizer.translate("resend_verification_code"),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(color: myGold),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          navigatTo(context: context, page: LoginScreen());
                        },
                        child: Text(
                          localizer.translate("login"),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(color: myGold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
