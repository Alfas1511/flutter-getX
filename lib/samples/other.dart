import 'package:flutter/material.dart';
import 'package:flutter_using_getx/controllers/Controller.dart';
import 'package:get/get.dart';

class Other extends StatelessWidget {
  Other({super.key});
  // You can ask Get to find a Controller that is being used by another page and redirect you to it.
  final Controller c = Get.find();

  @override
  Widget build(context) {
    // Access the updated count variable
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("${c.count}"),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: Text("Back to Home"),
            ),
          ],
        ),
      ),
    );
  }
}
