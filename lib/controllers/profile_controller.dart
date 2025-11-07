import 'package:flutter_using_getx/models/parent_model.dart';
import 'package:flutter_using_getx/utils/api_constants.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../services/api_service.dart';

class ProfileController extends GetxController {
  final ApiService api = ApiService();
  final storage = GetStorage();

  var isLoading = false.obs;
  var parentDetails = Rxn<ParentModel>();

  Future<void> getParentProfile() async {
    isLoading.value = true;
    try {
      final data = await api.getRequest(
        ApiConstants.parentProfileEndpoint,
        useAuth: true,
      );
      if (data['status'] == true) {
        parentDetails.value = ParentModel.fromJson(data['data']);
      } else {
        Get.snackbar(
          'Something went wrong',
          data['message'] ?? 'Invalid credentials',
        );
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
