import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:text_save/utils/app_color/app_color.dart';

class TextDetails extends StatelessWidget {
  const TextDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backGroundColor,
      appBar: AppBar(
        title: Text("Text Details"),
        centerTitle: true,
        backgroundColor: AppColor.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///==============> Title <=================
              Row(
                children: [
                  SvgPicture.asset("assets/icon_svg/text.svg"),
                  SizedBox(width: 10),
                  Text(
                    " Text Title",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25, bottom: 10),
                child: Text(" Design Landing Page Header"),
              ),

              ///==============> Divider <================
              Divider(color: AppColor.primary),

              ///===============> Description <=================
              Row(
                children: [
                  SvgPicture.asset("assets/icon_svg/text.svg"),
                  SizedBox(width: 10),
                  Text(
                    " Description",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25, bottom: 10),
                child: Text(
                  "Create a clean, responsive header section for the landing page. Include logo, navigation menu, search bar, and a primary call-to-action button. Ensure mobile responsiveness and use the brand green",
                ),
              ),

              ///==============> Divider <================
              Divider(color: AppColor.primary),

              ///========== Button =================
              SizedBox(width: 10),
              Row(
                spacing: 15,
                children: [
                  ///===============> Custom Small Button Delete <====================
                  CustomSmallButton(
                    title: "Delete",
                    titleColor: Colors.black,
                    bColor: Colors.red,
                    fillColor: AppColor.fRead,
                    onTap: () {},
                    icon: "delete",
                  ),

                  ///===============> Custom Small Button Edit <====================
                  CustomSmallButton(
                    title: "Edit Text",
                    bColor: AppColor.primary,
                    onTap: () {},
                    icon: "edit",
                    fillColor: AppColor.fPrimary,
                    titleColor: Colors.black,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomSmallButton extends StatelessWidget {
  const CustomSmallButton({
    super.key,
    required this.title,
    required this.bColor,
    required this.onTap,
    required this.icon,
    required this.fillColor,
    required this.titleColor,
  });
  final String title;
  final Color titleColor;
  final String icon;
  final Color bColor;
  final Color fillColor;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
        height: 36,
        width: 130,
        // padding: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: fillColor,
          border: Border.all(color: bColor),
        ),

        child: Row(
          spacing: 10,
          children: [
            SizedBox(width: 10),
            SvgPicture.asset("assets/icon_svg/$icon.svg"),
            Text(title, style: TextStyle(color: titleColor)),
          ],
        ),
      ),
    );
  }
}
