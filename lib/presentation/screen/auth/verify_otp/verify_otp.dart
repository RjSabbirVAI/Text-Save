import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/presentation/widget/custom_button/custom_button.dart';
import 'package:text_save/utils/app_color/app_color.dart';
import 'package:text_save/utils/static_string/static_string.dart';

class VerifyOtp extends StatelessWidget {
  const VerifyOtp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100),
            Text(
              StaticString.digitCode,
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 45),
            ),
            SizedBox(height: 10),
            Text(StaticString.pleaseEnterThe),
            SizedBox(height: 20),
            Pinput(length: 6),
            SizedBox(height: 50),
            CustomButton(
              opTap: () {
                Get.toNamed(AppRoutes.homeScreen);
              },
              title: "Confirm",
              color: AppColor.primary,
            ),
          ],
        ),
      ),
    );
  }
}
