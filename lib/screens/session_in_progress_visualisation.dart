import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';

import '../constants/app_colors.dart';

class SessionInProgressVisualisation extends StatelessWidget {
  const SessionInProgressVisualisation({super.key});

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
            "Session in Progress",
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
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              SizedBox(height: 30),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Image.asset(
                  "assets/guided_visualisation/guided_visualisation_money_manifestation.png",
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Manifesting Money: My Dream Wealth",
                style: TextStyle(color: AppColors.white, fontSize: 20),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.purple,
                  foregroundColor: AppColors.white,
                ),
                child: Text("PAUSE/RESUME", style: TextStyle(fontSize: 20)),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.purple,
                  foregroundColor: AppColors.white,
                ),
                child: Text("END SESSION", style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
