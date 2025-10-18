import 'dart:convert';

import 'package:flutter_test_case/models/user_model.dart';
import 'package:flutter_test_case/utils/asset_loader.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final AssetLoader _assetLoader;

  HomeController(this._assetLoader);

  @override
  void onInit() async {
    super.onInit();
    await fetchUser();
  }

  int? page = 1;
  int limit = 10;

  final isLoading = RxBool(false);
  final usersState = RxList<UserModel>();
  final message = RxString('');

  Future<void> fetchUser({bool refresh = false}) async {
    try {
      isLoading.value = true;
      message.value = '';

      if (refresh) {
        page = 1;
        usersState.clear();
      }

      if (page == null) return;

      final responseStr = await _assetLoader.loadString(
        'assets/json/dummy_users_$page.json',
      );
      final responseJson = jsonDecode(responseStr) as Map<String, dynamic>;

      final data = responseJson['data'] as List<dynamic>;
      final result = data.map((user) => UserModel.fromJson(user)).toList();

      if (result.isEmpty || result.length < limit) {
        page = null;
      } else {
        page = (page ?? 1) + 1;
      }

      if (refresh) {
        usersState.assignAll(result);
      } else {
        usersState.addAll(result);
      }
    } catch (e) {
      message.value = 'Failed to fetch users';
    } finally {
      isLoading.value = false;
    }
  }
}
