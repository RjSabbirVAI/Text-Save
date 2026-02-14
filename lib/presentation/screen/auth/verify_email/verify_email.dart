import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/presentation/widget/custom_button/custom_button.dart';
import 'package:text_save/presentation/widget/custom_textformfield/custom_text_form_field.dart';
import 'package:text_save/utils/app_color/app_color.dart';
import 'package:text_save/utils/static_string/static_string.dart';

class VerifyEmail extends StatelessWidget {
  const VerifyEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SizedBox(height: 100),
              Text(
                StaticString.verifyYourEmail,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 45),
              ),
              Text(StaticString.wellSendA),

              ///================> Email Address <===============
              SizedBox(height: 22),
              Text(
                StaticString.emailAddress,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              CustomTextFormField(
                controller: TextEditingController(),
                hinText: "Enter Email Address",
              ),

              ///==================> Button <====================
              SizedBox(height: 60),
              CustomButton(
                opTap: () {
                  Get.toNamed(AppRoutes.verifyOtp);
                },
                title: "Send",
                color: AppColor.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
