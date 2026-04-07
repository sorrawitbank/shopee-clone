import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';
import 'package:shopee_mock/app/data/category.dart' as category_data;
import 'package:shopee_mock/app/data/tag.dart' as tag_data;
import 'package:shopee_mock/app/modules/layouts/header.dart';
import 'package:shopee_mock/app/modules/layouts/nav_bar.dart';
import 'package:shopee_mock/app/modules/widgets/category_card.dart';
import 'package:shopee_mock/app/modules/widgets/tag_card.dart';
import 'package:shopee_mock/core/controller/landing_controller.dart';

class Landing extends StatelessWidget {
  const Landing({super.key});

  @override
  Widget build(BuildContext context) {
    final LandingController landingController = Get.find<LandingController>();
    final carouselImages = <String>[
      'lib/assets/picture1.png',
      'lib/assets/picture2.png',
      'lib/assets/picture3.png',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    color: const Color(0xFFEE4D2D),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        const NavBar(),
                        const SizedBox(height: 16),
                        const Header(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            height: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: CarouselSlider(
                              options: CarouselOptions(
                                height: 200,
                                viewportFraction: 1,
                                autoPlay: true,
                                autoPlayInterval: const Duration(seconds: 3),
                              ),
                              items: carouselImages
                                  .map(
                                    (imagePath) => Image.asset(
                                      imagePath,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SizedBox(
                            height: 200,
                            child: Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: SizedBox.expand(
                                      child: Image.asset(
                                        'lib/assets/placeholder_square.jpg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: SizedBox.expand(
                                      child: Image.asset(
                                        'lib/assets/placeholder_square.jpg',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    child: GridView.builder(
                      itemCount: tag_data.tags.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: tag_data.tags.length,
                        childAspectRatio: 0.78,
                        crossAxisSpacing: 18,
                      ),
                      itemBuilder: (context, index) {
                        return TagCard(tag: tag_data.tags[index]);
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(color: Color(0xFFEEEEEE)),
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xFFFF6A00),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Promotion Banner',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'หมวดหมู่',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              GridView.builder(
                                itemCount: category_data.categories.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount:
                                          category_data.categories.length,
                                      childAspectRatio: 0.78,
                                      crossAxisSpacing: 0,
                                    ),
                                itemBuilder: (context, index) {
                                  return CategoryCard(
                                    category: category_data.categories[index],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Obx(
              () => landingController.showFloatingBanner.value
                  ? Positioned(
                      bottom: 20,
                      right: 20,
                      child: SizedBox.square(
                        dimension: 120,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x20000000),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'lib/assets/placeholder_square.jpg',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              top: -8,
                              right: -8,
                              child: SizedBox.square(
                                dimension: 20,

                                child: IconButton.filled(
                                  onPressed:
                                      landingController.hideFloatingBanner,
                                  padding: EdgeInsets.zero,
                                  alignment: Alignment.center,
                                  iconSize: 12,
                                  style: IconButton.styleFrom(
                                    backgroundColor: const Color(0xFFEE4D2D),
                                    foregroundColor: Colors.white,
                                    minimumSize: const Size(20, 20),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  icon: const Icon(Icons.close),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
