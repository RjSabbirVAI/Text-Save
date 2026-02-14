import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/general_controller/general_controller.dart';
import 'package:text_save/presentation/screen/auth/verify_email/verify_email.dart';
import 'package:text_save/presentation/widget/custom_button/custom_button.dart';
import 'package:text_save/presentation/widget/custom_textformfield/custom_text_form_field.dart';
import 'package:text_save/utils/app_color/app_color.dart';
import 'package:text_save/utils/static_string/static_string.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var generalController = Get.find<GeneralController>();
    var globalKey = GlobalKey<FormState>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StaticString.createYour,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                Text(StaticString.joinTaskManager),

                ///==================> First Name <=====================
                SizedBox(height: 22),
                Text(
                  StaticString.firstName,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                CustomTextFormField(
                  controller: TextEditingController(),
                  hinText: "Enter First Name",
                ),

                ///==================> Last Name <=====================
                SizedBox(height: 22),
                Text(
                  StaticString.lastName,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                CustomTextFormField(
                  controller: TextEditingController(),
                  hinText: "Enter Last Name",
                ),

                ///==================> Email Address <=====================
                SizedBox(height: 22),
                Text(
                  StaticString.emailAddress,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                CustomTextFormField(
                  controller: TextEditingController(),
                  hinText: "Enter Your Email Address",
                ),

                ///==================> Email Address <=====================
                SizedBox(height: 22),
                Text(
                  StaticString.address,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                CustomTextFormField(
                  controller: TextEditingController(),
                  hinText: "Enter Your Address",
                ),

                ///==================> password <=====================
                SizedBox(height: 22),
                Text(
                  StaticString.password,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                CustomTextFormField(
                  controller: TextEditingController(),
                  hinText: "Enter Your Password",
                  isPass: true,
                ),

                ///==================> confirmPassword<=====================
                SizedBox(height: 22),
                Text(
                  StaticString.confirmPassword,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                CustomTextFormField(
                  controller: TextEditingController(),
                  hinText: "Enter Confirm Password",
                  isPass: true,
                ),

                ///==================> Checkbox <=====================
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        value: generalController.isCheckbox.value,
                        onChanged: (value) {
                          generalController.isCheckbox.value = value!;
                        },
                      ),
                    ),
                    Text(StaticString.iAgreeTo),
                  ],
                ),

                ///==================> Divider <=====================
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.black)),
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text(StaticString.or),
                    ),
                    Expanded(child: Divider(color: Colors.black)),
                  ],
                ),

                ///==================> logIn <=====================
                Row(
                  children: [
                    Text(StaticString.alreadyHaveAn),
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Text(
                        StaticString.logIn,
                        style: TextStyle(color: AppColor.primary),
                      ),
                    ),
                  ],
                ),

                /// ===============>  CustomButton <===============
                SizedBox(height: 30),
                CustomButton(
                  opTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VerifyEmail()),
                    );
                  },
                  title: "Continue",
                  color: AppColor.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
