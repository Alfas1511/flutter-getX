import 'package:get/get.dart';

class Controller extends GetxController {
  var count = 0.obs;
  var name = "".obs;

  increment() => count++;
  
  void setName(String newName) => {name.value = newName};
}
