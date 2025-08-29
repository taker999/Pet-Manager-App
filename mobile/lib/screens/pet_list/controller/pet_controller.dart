import 'package:get/get.dart';

import '../../../services/api_service.dart';
import '../../../utils/routes/app_routes.dart';
import '../model/pet.dart';


class PetController extends GetxController {
  final pets = <Pet>[].obs;
  final loading = false.obs;


  final name = ''.obs;
  final type = ''.obs;
  final age = ''.obs; // keep as string for TextField, convert to int
  final notes = ''.obs;


  @override
  void onInit() {
    super.onInit();
    if (ApiService.token != null) fetchPets();
  }


  Future<void> fetchPets() async {
    try {
      loading.value = true;
      final list = await ApiService.fetchPets();
      pets.assignAll(list.map((e) => Pet.fromJson(e)));
    } catch (e) {
      Get.snackbar('Error', e.toString());
      if (e.toString().contains('401')) Get.offAllNamed(AppRoutes.login);
    } finally {
      loading.value = false;
    }
  }


  Future<void> addPet() async {
    if (name.value.trim().isEmpty) {
      Get.snackbar('Invalid', 'Pet name required');
      return;
    }
    if (type.value.trim().isEmpty) {
      Get.snackbar('Invalid', 'Pet type required');
      return;
    }
    int? ageInt;
    if (age.value.isNotEmpty) {
      ageInt = int.tryParse(age.value);
      if (ageInt == null || ageInt < 0) {
        Get.snackbar('Invalid', 'Age must be a positive integer');
        return;
      }
    }
    try {
      loading.value = true;
      await ApiService.addPet(
        name: name.value.trim(),
        type: type.value.trim(),
        age: ageInt,
        notes: notes.value.trim().isEmpty ? null : notes.value.trim(),
      );

      name.value = '';
      type.value = '';
      age.value = '';
      notes.value = '';

      Get.back();
      await fetchPets();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      loading.value = false;
    }
  }
}