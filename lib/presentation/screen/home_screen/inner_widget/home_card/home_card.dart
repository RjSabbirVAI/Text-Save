import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({super.key, required this.title, required this.description});
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.only(top: 50),
      margin: EdgeInsets.only(bottom: 15),
      height: 140,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            spreadRadius: 0,
            blurRadius: 24,
            blurStyle: BlurStyle.outer,
            color: Colors.black12,
            offset: Offset(1, 1),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -65,
            right: -80,
            child: Transform(
              transform: Matrix4.skew(40, 10),
              child: Image.asset("assets/home_image/stack1.png"),
            ),
          ),
          Positioned(
            bottom: -10,
            left: -20,
            child: Transform(
              transform: Matrix4.skew(40, 10),
              child: Image.asset("assets/home_image/stack1.png"),
            ),
          ),
          Positioned(
            bottom: 10,
            left: -10,
            child: Transform(
              transform: Matrix4.skew(40, 10),
              child: Image.asset("assets/home_image/stack1.png"),
            ),
          ),

          Positioned(
            width: MediaQuery.of(context).size.width,
            top: 20,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset("assets/icon_svg/home_stack.svg"),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(title),
                ),
                Text(description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
