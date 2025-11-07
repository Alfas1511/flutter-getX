import 'package:flutter/material.dart';
import 'package:flutter_using_getx/controllers/Controller.dart';
import 'package:get/get.dart';

class Page1 extends StatelessWidget {
  Page1({super.key});

  final Controller c = Get.find(); // get the same controller instance
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Page 1"), backgroundColor: Colors.green[600]),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nameController,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  hint: Text("Enter name.."),
                  labelText: "Name",
                ),
                style: TextStyle(),
              ),
              ElevatedButton(
                onPressed: () {
                  c.setName(nameController.text); // update controller value
                  Get.back();
                },
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
