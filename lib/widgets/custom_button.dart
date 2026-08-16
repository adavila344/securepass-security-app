import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    final ButtonStyle style = ElevatedButton.styleFrom(
      backgroundColor: isPrimary
          ? Colors.redAccent
          : Colors.red.shade700,
      foregroundColor: Colors.white,
      textStyle: const TextStyle(fontSize: 20),
      minimumSize: Size(double.infinity, isPrimary ? 55 : 45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: style,
          onPressed: onPressed,
          child: Text(text),

        ),
      ),
    );
  }
}
