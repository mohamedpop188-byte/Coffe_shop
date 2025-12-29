

import 'package:flutter/material.dart';
import 'package:flutter_module_4/core/theme/style_color.dart';

class CustomeFormTextField extends StatefulWidget {
  final TextEditingController controller;
  final IconData icon;
  final String text;
  final bool isPassword;

  const CustomeFormTextField({
    super.key,
    required this.controller,
    required this.icon,
    required this.text,
    this.isPassword = false,
  });

  @override
  State<CustomeFormTextField> createState() => _CustomeFormTextFieldState();
}

class _CustomeFormTextFieldState extends State<CustomeFormTextField> {
  late bool _obscurePassword;
  bool _showIcon = true;

  @override
  void initState() {
    super.initState();
    _obscurePassword = widget.isPassword;

    // مراقبة النص داخل الـ TextField
    widget.controller.addListener(() {
      setState(() {
        _showIcon = widget.controller.text.isEmpty;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      style: TextStyle(color: AppColors.primary, fontSize: 19),

      obscureText: _obscurePassword,
      decoration: InputDecoration(
        prefixIcon: _showIcon
            ? Icon(widget.icon, color: AppColors.primary)
            : null,
        hintText: widget.text,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.primary,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              )
            : null,
      ),
    );
  }
}
