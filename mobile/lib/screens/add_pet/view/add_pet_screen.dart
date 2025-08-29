import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../pet_list/controller/pet_controller.dart';

class AddPetScreen extends StatelessWidget {
  const AddPetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<PetController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Add Pet')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Name *'),
              onChanged: (v) => c.name.value = v,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Type (e.g., Dog, Cat) *',
              ),
              onChanged: (v) => c.type.value = v,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(labelText: 'Age (years)'),
              onChanged: (v) => c.age.value = v,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(labelText: 'Notes'),
              onChanged: (v) => c.notes.value = v,
              maxLines: 3,
            ),
            const Spacer(),
            Obx(
              () => FilledButton.icon(
                onPressed: c.loading.value ? null : c.addPet,
                icon: const Icon(Icons.check),
                label:
                    c.loading.value
                        ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 6),
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          ),
                        )
                        : const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
