import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/routes/app_routes.dart';
// import '../../login/controller/auth_controller.dart';
import '../controller/pet_controller.dart';

class PetListScreen extends StatelessWidget {
  const PetListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(PetController());
    // final auth = Get.find<AuthController>();
    c.fetchPets();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Pets'),
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: () {})],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addPet),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (c.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (c.pets.isEmpty) return const Center(child: Text('No pets yet.'));
        return ListView.builder(
          itemCount: c.pets.length,
          itemBuilder: (context, index) {
            final pet = c.pets[index];
            return Card(
              child: ListTile(
                title: Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  pet.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: pet.notes != null ? Text(pet.notes.toString()) : null,
                trailing: Text(
                  '${pet.type} — Age: ${pet.age}',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
