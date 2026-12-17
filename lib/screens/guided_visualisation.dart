import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/session_in_progress_visualisation.dart';

import '../constants/app_colors.dart';

class GuidedVisualisation extends StatelessWidget {
  const GuidedVisualisation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey900,
      appBar: AppBar(
        backgroundColor: AppColors.grey800,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
        title: Center(
          child: Text(
            "Guided Visualisation",
            style: TextStyle(
              color: AppColors.purple,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            icon: Icon(Icons.home, color: AppColors.white),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  proBanner(),
        
                  commonTileGuidedVisualisation(
                    imagePath:
                        "assets/guided_visualisation/guided_visualisation_money_manifestation.png",
                    videoTitle: "Manifesting Money: My Dream Wealth",
                    navigateToStartSession: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SessionInProgressVisualisation()));
                    },
                  ),
        
                  commonTileGuidedVisualisation(imagePath: "assets/guided_visualisation/guided_visualisation_dream_home.png", videoTitle: "Manifesting My Dream Home", navigateToStartSession: (){}),

                  commonTileGuidedVisualisation(imagePath: "assets/guided_visualisation/guided_visualisation_dream_health.png", videoTitle: "Manifesting My Dream Health", navigateToStartSession: (){})
        
        
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Common Widgets

Widget commonTileGuidedVisualisation({
  required String imagePath,
  required String videoTitle,
  required VoidCallback navigateToStartSession,
}) {
  return Column(
    children: [
      SizedBox(height: 20),
      Container(
        decoration: BoxDecoration(
          border: BoxBorder.all(color: AppColors.grey),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 310,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(imagePath, fit: BoxFit.fitWidth),
                ),
              ),
              SizedBox(height: 10),
              Text(
                videoTitle,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              ElevatedButton(
                onPressed: navigateToStartSession,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.purple,
                  foregroundColor: AppColors.white,
                ),
                child: Text(
                  "Start Session",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget proBanner() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.workspace_premium, color: AppColors.yellow),
      Text(
        "ONLY FOR PRO MEMBERS",
        style: TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      Icon(Icons.workspace_premium, color: AppColors.yellow),
    ],
  );
}
