import 'package:flutter/material.dart';
import 'package:mpt_production/screens/create_gratitude_screen.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/my_gratitude.dart';

import '../constants/app_colors.dart';

class GratitudeScreen extends StatelessWidget {
  const GratitudeScreen({super.key});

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
        title: Text(
          "Gratitude",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                "Create your Gratitude and start Practicing",
                style: TextStyle(color: AppColors.blue),
              ),
              InkWell(onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>MyGratitude()));
              },
                child: commonTile(
                  myAffirmation: "I am grateful for the new opportunities that today brings",
                ),
              ),
          
              commonTile(
                myAffirmation: "I am thankful for my healthy body and peaceful mind",
              ),
              commonTile(myAffirmation: "I appreciate the love and support in my life"),
              commonTile(myAffirmation: "I am grateful for the lessons that help me grow"),
              commonTile(myAffirmation: "I feel thankful for the abundance flowing into my life"),
              commonTile(myAffirmation: "I appreciate the small joys that make my day beautiful"),
              commonTile(myAffirmation: "am grateful for the strength within me"),
              commonTile(myAffirmation: "I appreciate every moment of peace and happiness in my life"),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateGratitudeScreen()));
        },
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.purple,
        child: Icon(Icons.add),
      ),


    );

  }
}

// common widgets

Widget commonTile({required String myAffirmation}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    child: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Text(
          myAffirmation,
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    ),
  );
}
