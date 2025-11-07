import 'package:flutter/material.dart';
import 'package:flutter_using_getx/controllers/auth_controller.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());

  SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () {
      authController.checkLoginStatus();
    });

    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.flutter_dash, color: Colors.white, size: 100),
            SizedBox(height: 20),
            Text(
              "My Flutter App",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
