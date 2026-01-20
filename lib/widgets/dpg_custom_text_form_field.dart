import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {

  final String? hintText;
  final String? labelText;
  final String? helperText;
  final IconData? icon;
  final IconData? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String formProperty;
  final Map<String, String> formValues;
  final bool required;

  const CustomTextFormField({
    super.key,
    this.hintText,
    this.labelText,
    this.helperText,
    this.icon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    required this.formProperty,
    required this.formValues,
    this.required = true,
  });

  @override
  Widget build(BuildContext context) {

    return TextFormField(
      autofocus: true,
      keyboardType: keyboardType,
      obscureText: obscureText,

      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        helperText: helperText,

        icon: icon != null ? Icon(icon) : null,
        suffixIcon: suffixIcon != null ? Icon(suffixIcon) : null,
      ),

      onChanged: (value) {
        formValues[formProperty] = value;
      },

      validator: (value) {

        if (!required) return null;

        if (value == null || value.isEmpty) {
          return 'Este campo es obligatorio';
        }

        if (value.length < 6) {
          return 'Debe tener al menos 6 caracteres';
        }
        if (value.contains('apellidos') && value.length < 10){
          return 'El apellido debe tener al menos 10 caracteres';
        }

        return null;
      },
    );
  }
}
