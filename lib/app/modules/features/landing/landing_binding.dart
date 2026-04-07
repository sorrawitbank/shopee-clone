import 'package:get/get.dart';
import 'package:shopee_mock/core/controller/landing_controller.dart';

class LandingBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LandingController>(() => LandingController());
  }
}
