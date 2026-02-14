import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/core/dependency_injection/dependency_injection.dart';

void main() {
  DependencyInjection.binding();
  runApp(TextSaveApp());
}

class TextSaveApp extends StatelessWidget {
  const TextSaveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.logInScreen,
      getPages: AppRoutes.myPage,
    );
  }
}
