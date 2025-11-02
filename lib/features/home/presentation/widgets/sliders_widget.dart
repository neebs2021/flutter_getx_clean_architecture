import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

class SlidersWidget extends GetView<HomeController> {
  const SlidersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Sliders', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppDimensions.paddingMedium),
        Obx(
          () => Slider(
            value: controller.sliderValue.value,
            min: 0,
            max: 100,
            divisions: 10,
            label: controller.sliderValue.value.round().toString(),
            onChanged: (double value) => controller.sliderValue.value = value,
          ),
        ),
      ],
    );
  }
}
