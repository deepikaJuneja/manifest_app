import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/session_in_progress_meditation.dart';

import '../constants/app_colors.dart';

class MeditationScreen extends StatelessWidget {
  const MeditationScreen({super.key});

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
            "Meditation",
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
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    "Guided Meditation",
                    style: TextStyle(
                      color: AppColors.purple,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  proBanner(),

                  commonTileMeditation(
                    imagePath:
                        "assets/guided_meditation/meditation_man_vid1.png",
                    videoTitle:
                        "Day-1 : 10 MIN Guided Meditation To Clear Your Mind & Start New Positive Habits",
                    navigateToStartSession: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SessionInProgressMeditation(),
                        ),
                      );
                    },
                  ),

                  commonTileMeditation(
                    imagePath:
                        "assets/guided_meditation/meditation_woman_vid2.png",
                    videoTitle:
                        "Day-2: Guided Meditation For Powerful Positivity - Peace, Focus, & A Positive Mind In 10 Minutes",
                    navigateToStartSession: () {},
                  ),

                  commonTileMeditation(
                    imagePath:
                        "assets/guided_meditation/meditation_man_vid1.png",
                    videoTitle:
                        "Day-1 : 10 MIN Guided Meditation To Clear Your Mind & Start New Positive Habits",
                    navigateToStartSession: () {},
                  ),

                  commonTileMeditation(
                    imagePath:
                        "assets/guided_meditation/meditation_woman_vid2.png",
                    videoTitle:
                        "Day-2: Guided Meditation For Powerful Positivity - Peace, Focus, & A Positive Mind In 10 Minutes",
                    navigateToStartSession: () {},
                  ),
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

Widget commonTileMeditation({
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
