import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;
  const CustomButton({super.key, required this.text, required this.onPressed, this.isOutlined = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: isOutlined
          ? OutlinedButton(
              onPressed: onPressed,
              child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
            )
          : ElevatedButton(
              onPressed: onPressed,
              child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
    );
  }
}