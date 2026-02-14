import 'package:flutter/material.dart';
import 'package:text_save/presentation/widget/custom_button/custom_button.dart';
import 'package:text_save/presentation/widget/custom_nev_bar/custom_nev_bar.dart';
import 'package:text_save/presentation/widget/custom_textformfield/custom_text_form_field.dart';
import 'package:text_save/utils/app_color/app_color.dart';

class AddText extends StatelessWidget {
  const AddText({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomNevBar(selectedIndex: 1),
      appBar: AppBar(
        title: Center(
          child: Text(
            "Add Text",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///=====================> Title <================
            Text(
              "Text Title",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            SizedBox(height: 6),
            CustomTextFormField(
              controller: TextEditingController(),
              hinText: "e.g. Design Landing Page Header",
            ),

            ///=============> Description <=================
            SizedBox(height: 20),
            Text(
              "Description",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            SizedBox(height: 6),

            CustomTextFormField(
              controller: TextEditingController(),
              hinText:
                  "e.g. Include logo, navigation, and CTA button with brand color",
            ),

            ///===========> Button <============
            SizedBox(height: 30),
            CustomButton(
              opTap: () {},
              title: "Save Text",
              color: AppColor.primary,
            ),
          ],
        ),
      ),
    );
  }
}
