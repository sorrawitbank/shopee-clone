import 'package:get/get.dart';
import 'package:shopee_mock/core/controller/global/language_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LanguageController>(LanguageController(), permanent: true);
  }
}
