import 'package:flutter/material.dart';
import 'package:mpt_production/screens/vision_board_screen.dart';

import '../constants/app_colors.dart';
import 'home_screen.dart';

class VisionBoardView extends StatelessWidget {
  const VisionBoardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          "Vision Board View",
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Here appears the list of all the images along with the text",
                  style: TextStyle(color: AppColors.purple, fontSize: 20),
                ),

                specificVisionBoardListView(
                  navigationto: () {
                    Navigator.pop(context);
                  },
                  textTitle: "Dream Job In 2026",
                  textDescription:
                      "This feels so nice that I am having my Dream Job that pays me more.",
                  imagePath:
                      "assets/vision_board_images/career_visualisation_images/supporting_coworkers.jpg",
                ),

                specificVisionBoardListView(
                  navigationto: () {},
                  textTitle: "Work Culture in workplace",
                  textDescription:
                      "This feels so nice that at my workplace all co-workers are very supportive and helpful",
                  imagePath:
                      "assets/vision_board_images/career_visualisation_images/leading_the_team.jpg",
                ),

                specificVisionBoardListView(navigationto: (){}, textTitle: "Received Job Offer", textDescription: "I have received  my dream job offer", imagePath: "assets/vision_board_images/career_visualisation_images/getting_offers.jpg"),



                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VisionBoardScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        foregroundColor: AppColors.white,
                        backgroundColor: AppColors.purple,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.image),
                          SizedBox(width: 5),
                          Text("Go to Vision Boards"),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget specificVisionBoardListView({
  required VoidCallback navigationto,
  required String textTitle,
  required String textDescription,
  required String imagePath,
}) {
  return Column(
    children: [
      Container(
        decoration: BoxDecoration(border: BoxBorder.all(color: AppColors.purple)),
        child: Column(
          children: [
            Container(
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColors.purple,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(color: AppColors.white),
                  child: Center(child: Image.asset(imagePath)),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(border: BoxBorder.all(color: AppColors.grey)),
              child: Text(textTitle, style: TextStyle(color: AppColors.grey)),
            ),
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(border: BoxBorder.all(color: AppColors.grey)),
              child: Text(textDescription, style: TextStyle(color: AppColors.grey)),
            ),
            Row(
              mainAxisAlignment: .center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    navigationto;
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: AppColors.white,
                    backgroundColor: AppColors.red,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.delete),
                      SizedBox(width: 5),
                      Text("Delete this from Vision Board"),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      SizedBox(height: 10,)
    ],
  );
}
