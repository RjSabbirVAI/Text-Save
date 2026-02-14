import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/utils/app_color/app_color.dart';

class CustomNevBar extends StatefulWidget {
  const CustomNevBar({super.key, this.selectedIndex = 0});
  final int selectedIndex;

  @override
  State<CustomNevBar> createState() => _CustomNevBarState();
}

class _CustomNevBarState extends State<CustomNevBar> {
  int myIndex = 0;
  @override
  void initState() {
    myIndex = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    List<String> title = ["My Text", "Add Text", "Profile"];
    List<String> icon = [
      "assets/icon_svg/n_home.svg",
      "assets/icon_svg/n_add_text.svg",
      "assets/icon_svg/n_profile.svg",
    ];
    return Container(
      height: 70,

      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: 24,
            spreadRadius: 0,
            color: Colors.black12,
          ),
        ],
        borderRadius: BorderRadius.circular(20),
        color: AppColor.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(title.length, (index) {
          return Column(
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    myIndex = index;
                  });
                  if (myIndex == 0) {
                    Get.toNamed(AppRoutes.homeScreen);
                  } else if (myIndex == 1) {
                    Get.toNamed(AppRoutes.addText);
                  } else {
                    Get.toNamed(AppRoutes.profileScreen);
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: myIndex == index
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(120),
                          color: AppColor.primary,
                        )
                      : null,
                  child: SvgPicture.asset(
                    icon[index],
                    colorFilter: ColorFilter.mode(
                      myIndex == index ? Colors.white : Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              Text(title[index]),
            ],
          );
        }),
      ),
    );
  }
}
