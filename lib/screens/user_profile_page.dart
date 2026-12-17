import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cyan,
      body: Center(child: Text("Profile Page")),
    );
  }
}
