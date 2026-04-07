import 'package:get/get.dart';
import 'package:shopee_mock/app/modules/features/landing/landing_binding.dart';
import 'package:shopee_mock/app/modules/features/landing/landing.dart';

final List<GetPage> appPages = [
  GetPage(name: "/", page: () => const Landing(), binding: LandingBinding()),
];
