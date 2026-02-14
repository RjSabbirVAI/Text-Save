import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/general_controller/general_controller.dart';
import 'package:text_save/utils/app_color/app_color.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hinText,
    this.isPass = false,
  });
  final TextEditingController controller;
  final String hinText;
  final bool isPass;

  @override
  Widget build(BuildContext context) {
    var generalController = Get.find<GeneralController>();
    return Obx(
      () => TextFormField(
        controller: controller,
        obscureText: generalController.isVisibility.value,
        decoration: InputDecoration(
          suffixIcon: isPass
              ? IconButton(
                  onPressed: () {
                    generalController.toggleIcon();
                  },
                  icon: Icon(
                    generalController.isVisibility.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                )
              : null,

          hintText: hinText,
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.primary),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
