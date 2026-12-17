import 'package:flutter/material.dart';

class TextWithIcon extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color textColour;
  final Color iconColour;
  final Color backgroundColor;
  final VoidCallback onPressed;
  const TextWithIcon({
    super.key,
    required this.onPressed,
    required this.textColour,
    required this.text,
    required this.icon,
    required this.iconColour,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColour),
      label: Text(
        text,
        style: TextStyle(
          color: textColour,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}