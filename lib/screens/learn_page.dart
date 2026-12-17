import 'package:flutter/material.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/play_chapter_page.dart';

import '../constants/app_colors.dart';

class LearnPage extends StatelessWidget {
  const LearnPage({super.key});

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
        title: Center(
          child: Text(
            "Learn to Manifest",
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
      backgroundColor: AppColors.black,
      body: Center(
        child: Column(
          children: [
            proBanner(),
            SizedBox(height: 10,),
            Expanded(
              child: ListView.builder(itemCount: AppConstants.courseChapterList.length,itemBuilder: (context, index){
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Container(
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
                                  child: Image.asset(AppConstants.courseChapterList[index].courseChapterImagePath, fit: BoxFit.fitWidth),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                AppConstants.courseChapterList[index].courseChapterName,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5),
                              ElevatedButton(
                                onPressed: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PlayChapterPage()));
                                },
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
                    ),
                    SizedBox(height: 10,)
                  ],
                );
              }),
            )
          ],
        ),
      ),
    );
  }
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