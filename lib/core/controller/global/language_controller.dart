import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  final ValueNotifier<String?> selectedLanguage = ValueNotifier<String?>('ไทย');

  final List<String> languages = ['ไทย', 'English'];

  void changeLanguage(String language) {
    selectedLanguage.value = language;
  }

  @override
  void onClose() {
    selectedLanguage.dispose();
    super.onClose();
  }
}
