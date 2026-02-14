import 'package:get/get.dart';

class GeneralController extends GetxController {
  RxBool isCheckbox = false.obs;
  RxBool isVisibility = false.obs;
  void toggleIcon() {
    isVisibility.value = !isVisibility.value;
  }
}
