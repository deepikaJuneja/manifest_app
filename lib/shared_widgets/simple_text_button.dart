import 'package:flutter/material.dart';

class SimpleTextButton extends StatelessWidget {
  final String text;
  final Color textColour;
  final Color backgroundColor;
  final VoidCallback onPressed;
  const SimpleTextButton({
    super.key,
    required this.text,
    required this.textColour,
    required this.backgroundColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
       style: ElevatedButton.styleFrom(backgroundColor: backgroundColor,),
      child: Text(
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