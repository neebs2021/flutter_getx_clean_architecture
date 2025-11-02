import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

class OtherWidgetsWidget extends GetView<HomeController> {
  const OtherWidgetsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Other Widgets', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppDimensions.paddingMedium),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Obx(
              () => Checkbox(
                value: controller.isChecked.value,
                onChanged: (bool? value) => controller.isChecked.value = value ?? false,
              ),
            ),
            Obx(
              () => Switch(
                value: controller.isSwitched.value,
                onChanged: (bool value) => controller.isSwitched.value = value,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingMedium),
        Obx(
          () => Radio<String>(
            value: 'Option A',
            groupValue: controller.radioValue.value,
            onChanged: (String? value) => controller.radioValue.value = value!,
          ),
        ),
        const Text('Option A'),
        Obx(
          () => Radio<String>(
            value: 'Option B',
            groupValue: controller.radioValue.value,
            onChanged: (String? value) => controller.radioValue.value = value!,
          ),
        ),
        const Text('Option B'),
      ],
    );
  }
}
