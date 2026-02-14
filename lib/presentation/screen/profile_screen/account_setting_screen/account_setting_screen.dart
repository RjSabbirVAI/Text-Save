import 'package:flutter/material.dart';
import 'package:text_save/presentation/widget/profile_custom_button/profile_custom_button.dart';

class AccountSettingScreen extends StatelessWidget {
  const AccountSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Account Setting"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          ///=================== change_password ====================
          children: [
            ProfileCustomButton(
              icon: "change_password",
              name: "Change Password",
              oneTap: () {},
            ),
            ProfileCustomButton(
              icon: "delete_account",
              name: "Delete Account",
              oneTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
