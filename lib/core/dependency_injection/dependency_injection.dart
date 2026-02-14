import 'package:get/get.dart';
import 'package:text_save/core/app_routes/app_routes.dart';
import 'package:text_save/core/general_controller/general_controller.dart';
import 'package:text_save/presentation/screen/home_screen/inner_widget/home_controller/home_controller.dart';

class DependencyInjection {
  static binding() {
    Get.lazyPut(() => GeneralController());
    Get.lazyPut(() => AppRoutes());

    ///===============> Home Screen Controller <=================
    Get.lazyPut(() => HomeController());
  }
}
