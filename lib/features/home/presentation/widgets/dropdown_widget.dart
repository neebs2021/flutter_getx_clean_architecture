import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

class DropdownWidget extends GetView<HomeController> {
  const DropdownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Dropdown', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppDimensions.paddingMedium),
        Obx(
          () => DropdownButton<String>(
            value: controller.selectedItem.value,
            items: ['Option 1', 'Option 2', 'Option 3'].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (String? newValue) => controller.selectedItem.value = newValue!,
          ),
        ),
      ],
    );
  }
}
