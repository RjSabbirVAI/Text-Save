import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/presentation/widget/custom_nev_bar/custom_nev_bar.dart';
import 'package:text_save/presentation/widget/profile_custom_button/profile_custom_button.dart';
import 'package:text_save/utils/app_color/app_color.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomNevBar(selectedIndex: 2),
      backgroundColor: AppColor.backGroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              // width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 2,
              width: double.infinity,
              //height: 260,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    height: 250,
                    width: MediaQuery.of(context).size.width,
                    child: Image.asset(
                      "assets/home_image/profile.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: MediaQuery.of(context).size.height / 3.5,
                    left: 191,
                    child: CircleAvatar(
                      maxRadius: 60,
                      backgroundImage: NetworkImage(
                        "https://images.unsplash.com/photo-1644971919836-1f352ce9ebf2?q=80&w=327&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                      ),
                    ),
                  ),
                ],
              ),
            ),

            ///=============== New Colum ===============
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ///=============== My ProFile Button =================
                  ProfileCustomButton(
                    icon: "profile",
                    name: "My ProFile",
                    oneTap: () {},
                  ),

                  ///=============== Account Setting Button =================
                  ProfileCustomButton(
                    icon: "setting",
                    name: "Account Setting",
                    oneTap: () {
                      Get.toNamed(AppRoutes.accountSettingScreen);
                    },
                  ),

                  ///=============== Text ===================
                  SizedBox(height: 10),
                  Text(
                    " More",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),

                  ///=============== Terms & Condition Button =================
                  SizedBox(height: 15),
                  ProfileCustomButton(
                    icon: "terms_condition",
                    name: "Terms & Condition",
                    oneTap: () {},
                  ),

                  ///=============== Privacy policy Button =================
                  ProfileCustomButton(
                    icon: "privacy_policy",
                    name: "Privacy policy",
                    oneTap: () {},
                  ),

                  ///=============== Help Support Button =================
                  ProfileCustomButton(
                    icon: "help_support",
                    name: "Help/Support",
                    oneTap: () {},
                  ),

                  ///===============  Log Out Button =================
                  ProfileCustomButton(
                    icon: "log_out",
                    name: "Log Out",
                    oneTap: () {
                      Get.toNamed(AppRoutes.logInScreen);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
