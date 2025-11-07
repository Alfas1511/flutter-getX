import 'package:flutter/material.dart';
import 'package:flutter_using_getx/controllers/profile_controller.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Fetch profile on page load
    controller.getParentProfile();

    return Scaffold(
      appBar: AppBar(title: Text("Parent Profile")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final parent = controller.parentDetails.value;

        if (parent == null) {
          return Center(child: Text("No parent details found"));
        }

        final info = parent.parentInfo;

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Parent Account",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              _buildRow("Parent ID", parent.id.toString()),
              _buildRow("Phone", parent.parentPhone),
              _buildRow("Status", parent.parentStatus ? "Active" : "Inactive"),

              Divider(height: 30, thickness: 1),

              if (info != null) ...[
                Text(
                  "Father Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 10),

                _buildRow("Name", info.fatherName),
                _buildRow("Email", info.fatherEmail),
                _buildRow("Phone", parent.parentPhone),
                _buildRow("Occupation", info.fatherOccupation),

                Divider(height: 30, thickness: 1),

                Text(
                  "Mother Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 10),

                _buildRow("Name", info.motherName),
                _buildRow("Email", info.motherEmail),
                _buildRow("Phone", info.motherPhone),
                _buildRow("Occupation", info.motherOccupation),
              ],
            ],
          ),
        );
      }),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
          Flexible(
            child: Text(
              value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
