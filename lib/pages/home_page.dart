import 'package:flutter/material.dart';
import 'package:flutter_using_getx/controllers/auth_controller.dart';
import 'package:flutter_using_getx/pages/profile_page.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  final AuthController authController = Get.find();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: authController.logout,
          ),
        ],
      ),
      body: Center(
        child: Obx(
          () => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Logged in as:", style: TextStyle(fontSize: 18)),
              SizedBox(height: 8),
              Text(
                authController.user.value?.parentPhone ?? 'Unknown User',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "Status: ${authController.user.value?.parentStatus ?? false}",
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Get.to(ProfilePage());
                },
                child: Text("Go to Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
