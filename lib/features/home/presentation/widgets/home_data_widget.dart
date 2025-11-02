import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

class HomeDataWidget extends GetView<HomeController> {
  const HomeDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Home Data', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppDimensions.paddingMedium),
        Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage.value != null) {
            return Column(
              children: [
                Text(
                  controller.errorMessage.value!,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.paddingMedium),
                ElevatedButton(onPressed: controller.retry, child: const Text('Retry')),
              ],
            );
          }

          if (controller.homeData.value != null) {
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.homeData.value!.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: AppDimensions.paddingSmall),
                    Text(controller.homeData.value!.description),
                  ],
                ),
              ),
            );
          }

          return const Text('No data available');
        }),
      ],
    );
  }
}
