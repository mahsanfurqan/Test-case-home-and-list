import 'package:flutter_test_case/models/user_model.dart';
import 'package:get/get.dart';

class UserDetailController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    getUserDetail();
  }

  final isLoading = RxBool(false);
  final userState = RxList<UserModel>();
  final message = RxString('');

  void getUserDetail() {
    try {
      isLoading.value = true;
      message.value = '';

      if (Get.arguments != null && Get.arguments is UserModel) {
        userState.assignAll([Get.arguments]);
      }
    } catch (e) {
      message.value = 'Failed to load user details';
    } finally {
      isLoading.value = false;
    }
  }
}
