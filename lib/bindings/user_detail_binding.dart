import 'package:get/get.dart';
import '../controllers/user_detail_controller.dart';

class UserDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserDetailController>(() => UserDetailController());
  }
}
