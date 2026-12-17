import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.purple,
      body: Center(
      child: Text("My Progress"),
    ),);
  }
}
