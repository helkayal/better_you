import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_strings.dart';

class HabitTextFields extends StatelessWidget {
  const HabitTextFields({
    super.key,
    required TextEditingController nameController,
    required TextEditingController descController,
    this.nameError,
  }) : _nameController = nameController,
       _descController = descController;

  final TextEditingController _nameController;
  final TextEditingController _descController;
  final String? nameError;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: _nameController,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge!,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return '';
            }
            return null;
          },
          decoration: _inputDecoration(
            context: context,
            hint: AppStrings.habitName.tr(),
            style: Theme.of(context).textTheme.bodyLarge!,
          ),
        ),
        if (nameError != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              nameError!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        const SizedBox(height: 2),
        TextFormField(
          controller: _descController,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium!,
          decoration: _inputDecoration(
            context: context,
            hint: AppStrings.habitDescription.tr(),
            style: Theme.of(context).textTheme.bodyMedium!,
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required BuildContext context,
    required String hint,
    required TextStyle style,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: style,
      contentPadding: const EdgeInsets.symmetric(vertical: 10),
      filled: false,
      border: InputBorder.none,
      focusedBorder: InputBorder.none,
      enabledBorder: InputBorder.none,
      errorBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      focusedErrorBorder: InputBorder.none,
      errorStyle: const TextStyle(height: 0, fontSize: 0),
    );
  }
}
