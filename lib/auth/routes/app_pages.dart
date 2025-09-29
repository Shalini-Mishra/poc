

import 'package:get/get.dart';
import 'package:poc_demo/auth/login/bindings/login_binding.dart';
import 'package:poc_demo/auth/login/screen/login_screen.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final pages = [
    GetPage(
      name: Routes.initial,
      page: () => LoginScreen(),
      binding: LogInBinding(),
    )
  ];
}