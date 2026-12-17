import 'package:flutter/material.dart';

import 'package:mpt_production/screens/create_goals.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/manifest_goals.dart';

import '../constants/app_colors.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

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
          "Goals",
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
        child: Column(
          children: [
            Text(
              "Create or Choose your Goal and start Manifesting",
              style: TextStyle(color: AppColors.blue),
            ),

            InkWell(onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ManifestGoals()));
            },
              child: commonTile(
                myGoal: "I have achieved the target assigned to me",
                actionToAchieve:
                    "I have done meeting with 250 clients and almost 90% of them have contributed to my business and due to this I could achieve the target",
              ),
            ),

            commonTile(
              myGoal:
                  "I am happy that I am having my Dream Job that pays me well and gives perfect work-life balance",
              actionToAchieve:
                  "I have upgraded my skills by learning new technologies and built my portfolio along with earning certificates of international standard and appearing in 15 Job interviews",
            ),

            commonTile(
              myGoal: "I have multiplied my wealth by 100 x in 3 months",
              actionToAchieve:
                  "I have invested and re-invested the surplus amount that I have in these 3 months in Share Market/Banks and other instruments the universe will guide to me. I am open to any other way that the universe will show for multiplying my wealth ",
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateGoals()),
          );
        },
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.purple,
        child: Icon(Icons.add),
      ),
    );
  }
}

// common widgets

Widget commonTile({required String myGoal, required String actionToAchieve}) {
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
        child: Column(
          children: [
            Text(
              myGoal,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Divider(),
            Text(
              actionToAchieve,
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
