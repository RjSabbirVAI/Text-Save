import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text_save/presentation/widget/custom_button/custom_button.dart';
import 'package:text_save/utils/app_color/app_color.dart';
import 'package:text_save/utils/static_string/static_string.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              SvgPicture.asset(
                "assets/image_onboarding_screen/1.svg",
                height: 280,
                width: 280,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(StaticString.manage, style: TextStyle(fontSize: 20)),
                  Text(StaticString.createCategorize),
                ],
              ),
              SizedBox(height: 120),
              CustomButton(
                opTap: () {},
                title: "Next >",
                color: AppColor.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
