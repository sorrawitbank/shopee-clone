import 'package:get/get.dart';
import 'package:shopee_mock/app/modules/bindings/landing_binding.dart';
import 'package:shopee_mock/app/modules/pages/landing.dart';

final List<GetPage> appPages = [
  GetPage(name: "/", page: () => const Landing(), binding: LandingBinding()),
];
