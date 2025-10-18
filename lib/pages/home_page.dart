import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test_case/controllers/home_controller.dart';
import 'package:flutter_test_case/utils/app_routes.dart';
import 'package:get/get.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: SafeArea(
        child: Obx(() {
          if (controller.message.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(controller.message.value),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => controller.fetchUser(refresh: true),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final users = controller.usersState;
          return NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollEndNotification &&
                  notification.metrics.extentAfter == 0 &&
                  !controller.isLoading.value &&
                  controller.page != null) {
                controller.fetchUser();
              }
              return false;
            },
            child: RefreshIndicator.adaptive(
              onRefresh: () async {
                await controller.fetchUser(refresh: true);
              },
              child: users.isEmpty && controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator.adaptive())
                  : ListView.builder(
                      key: const ValueKey('list_user'),
                      itemCount:
                          users.length + (controller.page != null ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index >= users.length) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: controller.isLoading.value
                                  ? const CircularProgressIndicator.adaptive()
                                  : const SizedBox(),
                            ),
                          );
                        }

                        final user = users[index];
                        return ListTile(
                          title: Text(user.firstName ?? 'No name'),
                          subtitle: Text(user.lastName ?? 'No last name'),
                          leading: CircleAvatar(
                            backgroundImage:
                                Platform.environment.containsKey('FLUTTER_TEST')
                                    ? const AssetImage(
                                            'assets/images/dummy_avatar.png')
                                        as ImageProvider
                                    : NetworkImage(user.avatar ?? ''),
                          ),
                          onTap: () => Get.toNamed(
                            AppRoutes.userDetail,
                            arguments: user,
                          ),
                        );
                      },
                    ),
            ),
          );
        }),
      ),
    );
  }
}
