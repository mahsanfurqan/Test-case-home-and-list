import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_detail_controller.dart';

class UserDetailPage extends GetView<UserDetailController> {
  const UserDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Detail'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(
        () {
          if (controller.message.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(controller.message.value),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => controller.getUserDetail(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }

          if (controller.userState.isEmpty) {
            return const Center(child: Text('No user data available'));
          }

          final user = controller.userState.first;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey[200],
                  backgroundImage:
                      Platform.environment.containsKey('FLUTTER_TEST')
                          ? const AssetImage('assets/images/dummy_avatar.png')
                              as ImageProvider
                          : NetworkImage(user.avatar ?? ''),
                ),
                const SizedBox(height: 24),
                _buildInfoCard(
                  title: 'Personal Information',
                  children: [
                    _buildInfoRow('First Name', user.firstName ?? 'N/A'),
                    _buildInfoRow('Last Name', user.lastName ?? 'N/A'),
                    _buildInfoRow('Email', user.email ?? 'N/A'),
                  ],
                ),
                const SizedBox(height: 16),
                _buildInfoCard(
                  title: 'Other Details',
                  children: [
                    _buildInfoRow('User ID', user.id.toString()),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
