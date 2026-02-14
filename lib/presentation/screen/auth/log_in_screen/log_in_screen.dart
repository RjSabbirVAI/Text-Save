import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/core/general_controller/general_controller.dart';
import 'package:text_save/presentation/widget/custom_button/custom_button.dart';
import 'package:text_save/presentation/widget/custom_textformfield/custom_text_form_field.dart';
import 'package:text_save/utils/app_color/app_color.dart';
import 'package:text_save/utils/static_string/static_string.dart';

class LogInScreen extends StatelessWidget {
  const LogInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var generalController = Get.find<GeneralController>();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                StaticString.welcome,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              Text(StaticString.stayProductive),

              ///===============> Email Address <=================
              SizedBox(height: 22),
              Text(
                StaticString.emailAddress,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),

              ///==================> Email Txt Form Field <=================
              SizedBox(height: 10),
              CustomTextFormField(
                controller: TextEditingController(),
                hinText: "Enter Your Email",
              ),

              ///==================> Password <=================
              SizedBox(height: 22),
              Text(
                StaticString.password,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),

              ///==================> Password Txt Form Field <=================
              SizedBox(height: 10),
              CustomTextFormField(
                controller: TextEditingController(),
                hinText: "Enter Your Password",
                isPass: true,
              ),

              /// ===============> Checkbox <===============
              SizedBox(height: 10),
              Row(
                children: [
                  Obx(() {
                    return Checkbox(
                      value: generalController.isCheckbox.value,
                      onChanged: (value) {
                        generalController.isCheckbox.value = value!;
                      },
                    );
                  }),
                  Text(
                    StaticString.rememberMe,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                ],
              ),

              /// ===============> Divider <===============
              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      StaticString.or,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              /// ===============> signUp <===============
              Row(
                spacing: 10,
                children: [
                  Text(StaticString.dontHave),

                  InkWell(
                    onTap: () {
                      Get.toNamed(AppRoutes.signUpScreen);
                    },
                    child: Text(
                      StaticString.signUp,
                      style: TextStyle(color: AppColor.primary),
                    ),
                  ),
                ],
              ),

              /// ===============>  Custom Button LogIn <===============
              SizedBox(height: 10),
              CustomButton(
                opTap: () {
                  Get.toNamed(AppRoutes.homeScreen);
                },
                title: StaticString.logIn,
                color: AppColor.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
