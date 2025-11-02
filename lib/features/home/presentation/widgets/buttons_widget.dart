import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';

class ButtonsWidget extends StatelessWidget {
  const ButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Buttons', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppDimensions.paddingMedium),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
            TextButton(onPressed: () {}, child: const Text('Text')),
            OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingMedium),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.thumb_up)),
            FloatingActionButton(onPressed: () {}, child: const Icon(Icons.add)),
          ],
        ),
      ],
    );
  }
}
