import 'package:flutter/material.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/selected_image_for_life_goal.dart';
import 'package:mpt_production/screens/selected_image_for_vision_board.dart';

import 'home_screen.dart';

class VisionBoardLifeGoalsAdd extends StatelessWidget {
  const VisionBoardLifeGoalsAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade800,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        title: Text(
          "Create Life Goals Vision Board",
          style: TextStyle(
            color: Colors.white,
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
            icon: Icon(Icons.home, color: Colors.white),
          ),
        ],
      ),
      body: Container(
        child: Column(
          children: [
            Text(
              "Tap on image to select and write your visualisation",
              style: TextStyle(color: Colors.purple, fontSize: 20),
            ),
            Container(
              height: 400,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,

                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: AppConstants.lifeGoalsRelatedVisualPics.length,
                  itemBuilder: (context, index) {

                    AppConstants.lifeGoalsRelatedVisualPics[index];

                    return InkWell(onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SelectedImageForLifeGoal()));

                    },
                      child: Card(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              AppConstants.lifeGoalsRelatedVisualPics[index].visionBoardLifeGoalsImagePath,
                              height: 80,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              AppConstants
                                  .lifeGoalsRelatedVisualPics[index]
                                  .visionBoardLifeGoalsName,
                              style: TextStyle(fontSize: 20),textAlign: .center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: InkWell(onTap: (){},
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(Icons.upload, color: Colors.white,size: 35,),
                        Text(
                          "Tap here to upload image from your gallery",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
}
