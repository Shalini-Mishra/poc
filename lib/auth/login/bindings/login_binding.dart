import 'package:get/get.dart';
import 'package:poc_demo/auth/login/controller/login_controller.dart';

class LogInBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LogInController>(
      () => LogInController(),
    );
  }
}
