import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Entity/user_entity.dart';

class UserController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  var isLoading = false.obs;

  Future<void> RegisterUser(userEntity user) async {
    isLoading.value = true;

    try {
      await _firestore.collection("User").add(user.toJson());
      Get.snackbar("Success", "User registered successfully");
    } catch (e) {
      Get.snackbar("Error", "Registration failed: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

}
