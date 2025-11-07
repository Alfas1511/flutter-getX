import 'package:flutter/material.dart';
import 'package:flutter_using_getx/controllers/Controller.dart';
import 'package:flutter_using_getx/samples/login.dart';
import 'package:flutter_using_getx/samples/other.dart';
import 'package:flutter_using_getx/samples/page1.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  final String? name;
  const Home({super.key, this.name});

  @override
  Widget build(context) {
    // Instantiate your class using Get.put() to make it available for all "child" routes there.
    final Controller c = Get.put(Controller());

    return Scaffold(
      // Use Obx(()=> to update Text() whenever count is changed.
      appBar: AppBar(title: Obx(() => Text("Clicks: ${c.count}"))),

      // Replace the 8 lines Navigator.push by a simple Get.to(). You don't need context
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text("Name: ${c.name}")),
            ElevatedButton(
              child: Text("Go to Other"),
              onPressed: () => Get.to(Other()),
            ),
            ElevatedButton(
              onPressed: () => Get.to(Login()),
              child: Text("Go to Login"),
            ),

            ElevatedButton(
              onPressed: () => Get.to(Page1()),
              child: Text("Go to Page 1"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: c.increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
