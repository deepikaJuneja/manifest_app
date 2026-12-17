import 'package:flutter/material.dart';


class CommonAuthTextField extends StatelessWidget {
  final String textFieldHint;
  final IconData prefixIconData;
  final TextEditingController textEditingController;
  final Widget? suffixWidget;
  const CommonAuthTextField({
    super.key,
    required this.textFieldHint,
    required this.prefixIconData,
    required this.textEditingController,
    this.suffixWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 45, // Jitni height chahiye control karo
        alignment:
        Alignment.centerLeft, // Container textfield ko center mein rakhega
        padding: EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextField(
          controller: TextEditingController(),
          cursorHeight: 20,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          textAlignVertical: TextAlignVertical
              .top, // jab text filed center m kr di tho isko top rkho
          textAlign: TextAlign.start, // Horizontal Alignment: Left
          decoration: InputDecoration(
            hintText: textFieldHint,
            suffixIcon: suffixWidget,
            prefixIcon: Icon(prefixIconData),
            border: InputBorder.none, // Default border hata do
            isCollapsed: true, // Extra inner space khatam karne ke liye
          ),
        ),
      ),
    );
  }
}