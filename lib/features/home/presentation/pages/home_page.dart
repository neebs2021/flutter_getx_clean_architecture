import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/core/constants/app_strings.dart';
import 'package:getx_clean_arch_template/features/home/presentation/controllers/home_controller.dart';
import 'package:getx_clean_arch_template/features/home/presentation/widgets/index.dart';
import 'package:get/get.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingMedium),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeDataWidget(),
            Divider(height: 40),
            ButtonsWidget(),
            Divider(height: 40),
            TextFieldsWidget(),
            Divider(height: 40),
            DropdownWidget(),
            Divider(height: 40),
            SlidersWidget(),
            Divider(height: 40),
            OtherWidgetsWidget(),
          ],
        ),
      ),
    );
  }
}
