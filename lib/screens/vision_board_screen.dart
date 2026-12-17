


import 'package:flutter/material.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/create_new_vision_board.dart';
import 'package:mpt_production/screens/vision_board_career_add.dart';


import 'package:mpt_production/screens/vision_board_life_goals_add.dart';
import 'package:mpt_production/screens/vision_board_view.dart';

import '../constants/app_colors.dart';
import 'home_screen.dart';

class VisionBoardScreen extends StatelessWidget {
  const VisionBoardScreen({super.key});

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
          "Vision Board",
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
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  "Visualize your dreams and manifest your reality",
                  style: TextStyle(
                    color: AppColors.purple,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CreateNewVisionBoard(),
                    ),
                  );
                },
                child: createVisionBoardContainer(),
              ),

              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: AppConstants.visionBoardCategories.length,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              AppConstants.visionBoardCategories[index],
                              style: TextStyle(color: AppColors.purple),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                      ],
                    );
                  },
                ),
              ),
              visionBoardImageCollection(
                navigateToVisionBoardAddToSpecificCategory: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VisionBoardCareerAdd(),
                    ),
                  );
                },
                navigateToViewBoard: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => VisionBoardView()),
                  );
                },
                categoryOfVisionBoard: "Career",
                numberOfImages: "11 Images",
                timeAgo: "1 Week Ago",
                bgColor: AppColors.green,
              ),
              visionBoardImageCollection(
                navigateToVisionBoardAddToSpecificCategory: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>VisionBoardLifeGoalsAdd()));
                },
                navigateToViewBoard: () {},
                categoryOfVisionBoard: "Life Goal",
                numberOfImages: "12 Images",
                timeAgo: "2 Week Ago",
                bgColor: AppColors.purple,
              ),
              visionBoardImageCollection(
                navigateToVisionBoardAddToSpecificCategory: () {},
                navigateToViewBoard: () {},
                categoryOfVisionBoard: "Health",
                numberOfImages: "15 Images",
                timeAgo: "3 Week Ago",
                bgColor: AppColors.blue,
              ),
              visionBoardImageCollection(
                navigateToVisionBoardAddToSpecificCategory: () {},
                navigateToViewBoard: () {},
                categoryOfVisionBoard: "Relations",
                numberOfImages: "10 Images",
                timeAgo: "4 Week Ago",
                bgColor: AppColors.pink,
              ),
              visionBoardImageCollection(
                navigateToVisionBoardAddToSpecificCategory: () {},
                navigateToViewBoard: () {},
                categoryOfVisionBoard: "Career",
                numberOfImages: "10 Images",
                timeAgo: "1 Week Ago",
                bgColor: AppColors.cyan,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget createVisionBoardContainer() {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: Container(
      height: 120,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.purple, AppColors.blue900, AppColors.indigo900],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add, size: 40, color: AppColors.white),
          SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Create New Vision Board",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Start manifesting your dreams with images",
                style: TextStyle(color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget visionBoardImageCollection({
  required VoidCallback navigateToVisionBoardAddToSpecificCategory,
  required VoidCallback navigateToViewBoard,
  required String categoryOfVisionBoard,
  required String numberOfImages,
  required String timeAgo,
  required Color bgColor,
}) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Container(
          decoration: BoxDecoration(
            border: BoxBorder.all(color: AppColors.grey),

            boxShadow: [BoxShadow(spreadRadius: 1, color: AppColors.grey)],
          ),

          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(color: bgColor),
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      Icon(Icons.image, color: AppColors.white, size: 50),
                      SizedBox(height: 10),
                      Text(
                        numberOfImages,
                        style: TextStyle(color: AppColors.white, fontSize: 30),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: AppColors.white),
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 90,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: AppColors.purple50,
                              ),
                              child: Text(
                                categoryOfVisionBoard,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: AppColors.purple),
                              ),
                            ),
                            Text(timeAgo, style: TextStyle(color: AppColors.grey)),
                          ],
                        ),
                      ),
                      SizedBox(height: 15),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Add Title to your Vision Board",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText:
                                "Add short Description to your Vision Board",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: InkWell(
                          onTap: () {
                            navigateToViewBoard();
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: AppColors.deepPurple,
                            ),
                            child: Center(
                              child: Text(
                                "View Board",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: InkWell(
                          onTap: () {
                            navigateToVisionBoardAddToSpecificCategory();
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: AppColors.purple,
                            ),
                            child: Center(
                              child: Text(
                                "+ Add more Images to this Vision Board",
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      SizedBox(height: 15),
    ],
  );
}
