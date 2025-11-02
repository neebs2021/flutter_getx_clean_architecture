import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';

class TextFieldsWidget extends StatelessWidget {
  const TextFieldsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Text Fields', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppDimensions.paddingMedium),
        TextField(decoration: const InputDecoration(labelText: 'Basic TextField')),
        const SizedBox(height: AppDimensions.paddingMedium),
        TextFormField(
          decoration: const InputDecoration(labelText: 'TextFormField with validation'),
        ),
      ],
    );
  }
}
