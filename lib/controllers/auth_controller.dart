import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../utils/api_constants.dart';
import '../pages/home_page.dart';
import '../pages/auth/login_page.dart';

class AuthController extends GetxController {
  final ApiService api = ApiService();
  final storage = GetStorage();

  var isLoading = false.obs;
  var user = Rxn<UserModel>();
  var token = ''.obs;

  // Check login status
  Future<void> checkLoginStatus() async {
    String? savedToken = storage.read('token');
    Map<String, dynamic>? savedUser = storage.read('user');

    if (savedToken != null && savedToken.isNotEmpty && savedUser != null) {
      token.value = savedToken;
      user.value = UserModel.fromJson(savedUser);
      Get.offAll(() => HomePage());
    } else {
      Get.offAll(() => LoginPage());
    }
  }

  // Login logic
  Future<void> login(String phone, String password) async {
    isLoading.value = true;
    try {
      final data = await api.postRequest(ApiConstants.loginEndpoint, {
        'parent_phone': phone,
        'parent_password': password,
      });
      if (data['status'] == true) {
        final userData = data['data']['parentIn'];
        final authToken = data['data']['token'];

        token.value = authToken;
        user.value = UserModel.fromJson(userData);

        storage.write('token', token.value);
        storage.write('user', user.value!.toJson());

        Get.snackbar('Success', data['message']);
        Get.offAll(() => HomePage());
      } else {
        Get.snackbar('Login Failed', data['message'] ?? 'Invalid credentials');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    token.value = '';
    user.value = null;
    storage.remove('token');
    storage.remove('user');
    Get.offAll(() => LoginPage());
  }
}
