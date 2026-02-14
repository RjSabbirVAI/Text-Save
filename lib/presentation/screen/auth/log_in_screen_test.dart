import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/general_controller/general_controller.dart';

class LogInScreenTest extends StatelessWidget {
  const LogInScreenTest({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    var generalController = Get.find<GeneralController>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 150),
            Obx(
              () => TextFormField(
                obscureText: generalController.isVisibility.value,
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Email",
                  suffixIcon: GestureDetector(
                    onTap: () {
                      generalController.isVisibility.value =
                          !generalController.isVisibility.value;
                    },
                    child: Icon(
                      generalController.isVisibility.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
            SizedBox(height: 150),
            Obx(
              () => TextFormField(
                obscureText: generalController.isVisibility.value,
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Email",
                  suffixIcon: GestureDetector(
                    onTap: () {
                      generalController.toggleIcon();
                    },
                    child: Icon(
                      generalController.isVisibility.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
