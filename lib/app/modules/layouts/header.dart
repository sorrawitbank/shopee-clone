import 'package:flutter/material.dart';
import 'package:shopee_mock/app/data/promotion.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(width: 24),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag, size: 64, color: Colors.white),
            Text('Shopee', style: TextStyle(color: Colors.white, fontSize: 32)),
          ],
        ),
        const SizedBox(width: 48),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 36,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'ลูกค้าใหม่ รับเลย โค้ดส่วนลด หรือโค้ดส่งฟรี',
                    suffixIcon: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEE4D2D),
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: Icon(Icons.search, color: Colors.white),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final promotion in promotions)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Text(
                          promotion,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 48),
        const Icon(Icons.shopping_cart_outlined, size: 32, color: Colors.white),
        const SizedBox(width: 72),
      ],
    );
  }
}
