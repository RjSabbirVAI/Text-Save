import 'package:flutter/material.dart';
import 'package:text_save/utils/static_string/static_string.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///=====================>  CircleAvatar <=========================
        Row(
          children: [
            SizedBox(height: 5),
            CircleAvatar(
              backgroundImage: NetworkImage(
                "https://plus.unsplash.com/premium_photo-1770454926227-1f85967ea534?q=80&w=725&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
              ),
            ),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  StaticString.hello,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                Text(StaticString.welcomeTo),
              ],
            ),
          ],
        ),

        ///=============
        SizedBox(height: 15),
        Text(
          " My Text",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ],
    );
  }
}
