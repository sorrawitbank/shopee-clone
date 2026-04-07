import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:get/get.dart';
import 'package:shopee_mock/core/controller/global/language_controller.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final LanguageController languageController =
        Get.find<LanguageController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Row(
          children: [
            Text('Seller Centre', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            Text('|', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            Text('เปิดร้านค้า', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            Text('|', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            Text('ดาวน์โหลด', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            Text('|', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            Text('ติดตามเราบน', style: TextStyle(color: Colors.white)),
          ],
        ),
        Row(
          children: [
            const Text('การแจ้งเตือน', style: TextStyle(color: Colors.white)),
            const SizedBox(width: 10),
            const Text('ช่วยเหลือ', style: TextStyle(color: Colors.white)),
            DropdownButtonHideUnderline(
              child: DropdownButton2<String>(
                valueListenable: languageController.selectedLanguage,
                items: languageController.languages
                    .map(
                      (language) => DropdownItem<String>(
                        value: language,
                        child: Text(
                          language,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    languageController.changeLanguage(value);
                  }
                },
                iconStyleData: const IconStyleData(
                  icon: Icon(Icons.keyboard_arrow_down, color: Colors.white),
                  iconSize: 18,
                ),
                dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                    color: Colors.deepOrange,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                style: const TextStyle(color: Colors.black87, fontSize: 14),
              ),
            ),
            const Text('สมัครใหม่', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            Text('|', style: TextStyle(color: Colors.white)),
            SizedBox(width: 5),
            const Text('เข้าสู่ระบบ', style: TextStyle(color: Colors.white)),
          ],
        ),
      ],
    );
  }
}
