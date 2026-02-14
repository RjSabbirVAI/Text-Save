import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:text_save/utils/app_color/app_color.dart';

class ProfileCustomButton extends StatelessWidget {
  const ProfileCustomButton({
    super.key,
    required this.icon,
    required this.name,
    required this.oneTap,
  });
  final String icon;
  final String name;
  final Function oneTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColor.white,
          boxShadow: [BoxShadow(color: Colors.black)],
          border: Border(
            top: BorderSide(color: Colors.black45),
            bottom: BorderSide(color: Colors.black45),
            // left: BorderSide(color: Colors.black),
          ),
          borderRadius: BorderRadius.circular(5),
        ),

        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 20,
                children: [
                  ///================ Profile Icon ============
                  SvgPicture.asset("assets/icon_svg/$icon.svg"),

                  ///=============== profile Text =============
                  Text(
                    name,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                ],
              ),

              ///============= Icon =======================
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      oneTap();
                    },
                    child: Icon(
                      Icons.arrow_forward_ios_sharp,
                      color: AppColor.primary,
                    ),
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
