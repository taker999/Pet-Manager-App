import 'package:get/get.dart';

import '../../../services/api_service.dart';
import '../../../utils/routes/app_routes.dart';


class AuthController extends GetxController {
  final email = ''.obs;
  final password = ''.obs;
  final loading = false.obs;


  Future<void> doLogin() async {
    if (email.value.isEmpty || !email.value.contains('@')) {
      Get.snackbar('Invalid', 'Enter a valid email');
      return;
    }
    if (password.value.length < 6) {
      Get.snackbar('Invalid', 'Password must be 6+ chars');
      return;
    }
    try {
      loading.value = true;
      await ApiService.login(email.value.trim(), password.value);
      Get.offAllNamed(AppRoutes.pets);
    } catch (e) {
      Get.snackbar('Login failed', e.toString());
    } finally {
      loading.value = false;
    }
  }


  Future<void> doRegister() async {
    if (email.value.isEmpty || !email.value.contains('@')) {
      Get.snackbar('Invalid', 'Enter a valid email');
      return;
    }
    if (password.value.length < 6) {
      Get.snackbar('Invalid', 'Password must be 6+ chars');
      return;
    }
    try {
      loading.value = true;
      await ApiService.register(email.value.trim(), password.value);
      Get.snackbar('Success', 'Registered. Please login.');
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      Get.snackbar('Register failed', e.toString());
    } finally {
      loading.value = false;
    }
  }
}