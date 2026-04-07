import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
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
            Text('การแจ้งเตือน', style: TextStyle(color: Colors.white)),
            SizedBox(width: 10),
            Text('ช่วยเหลือ', style: TextStyle(color: Colors.white)),
            SizedBox(width: 10),
            Text('เปิดร้านค้า', style: TextStyle(color: Colors.white)),
            SizedBox(width: 10),
            Text('สมัครใหม่', style: TextStyle(color: Colors.white)),
            SizedBox(width: 10),
            Text('เข้าสู่ระบบ', style: TextStyle(color: Colors.white)),
          ],
        ),
      ],
    );
  }
}
