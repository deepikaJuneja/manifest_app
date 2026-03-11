import 'package:flutter/material.dart';
import 'package:mpt_production/models/app_constants.dart';

import 'home_screen.dart';

class CreateNewVisionBoard extends StatelessWidget {
  const CreateNewVisionBoard({super.key});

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
          "Create Vision Board",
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
              "Choose from the Vision Board Category",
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
                  itemCount: AppConstants.chooseVisionBoardCategories.length,
                  itemBuilder: (context, index) {
                    final category =
                        AppConstants.chooseVisionBoardCategories[index];

                    return InkWell(onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> AppConstants.navigateToVisionBoardCreation[index]));
                    },
                      child: Card(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              category.visionBoardCategoryImagePath,
                              height: 80,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              AppConstants
                                  .chooseVisionBoardCategories[index]
                                  .visionBoardCategoryName,
                              style: TextStyle(fontSize: 20),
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text(
                    "Upgrade to PRO version for adding more than one Vision Board",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                    textAlign: TextAlign.center,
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
