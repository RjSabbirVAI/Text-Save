import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/presentation/screen/home_screen/inner_widget/home_card/home_card.dart';
import 'package:text_save/presentation/screen/home_screen/inner_widget/home_controller/home_controller.dart';
import 'package:text_save/presentation/screen/home_screen/inner_widget/profile_section/profile_section.dart';
import 'package:text_save/presentation/widget/custom_nev_bar/custom_nev_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.find<HomeController>();
    return Scaffold(
      bottomNavigationBar: CustomNevBar(selectedIndex: 0),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///============= Profile Section ================
            ProfileSection(),

            ///=============  Text Card ================
            SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                itemCount: homeController.cardData.length,
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    Get.toNamed(AppRoutes.textDetails);
                  },
                  child: HomeCard(
                    title: homeController.cardData[index]["title"]!,
                    description: homeController.cardData[index]["description"]!,
                  ),
                ),
              ),
            ),

            ///============= Home Card ================
            // Column(
            //   children: List.generate(5, (index) {
            //     return HomeCard();
            //   }),
            // ),
          ],
        ),
      ),
    );
  }
}
