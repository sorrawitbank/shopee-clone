import 'package:get/get.dart';

class LandingController extends GetxController {
  final RxBool showFloatingBanner = true.obs;

  void hideFloatingBanner() {
    showFloatingBanner.value = false;
  }
}
