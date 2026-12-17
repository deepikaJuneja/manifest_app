import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class ManifestationTv extends StatelessWidget {
  const ManifestationTv({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey900,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },

                style: TextStyle(color: AppColors.white),
                decoration: InputDecoration(

                    hintText: "Search here...",
                    hintStyle: TextStyle(color: AppColors.grey),
                    prefixIcon: Icon(Icons.search, color: AppColors.white),
                    suffixIcon:
                    IconButton(
                      icon: Icon(Icons.clear, color: AppColors.white),
                      onPressed: () {

                      },
                    )

                ),
              ),
            ),
            SizedBox(height: 5,),
            Container(height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.yellow
            ),
            child: Center(child: Text("Video will play here")),),
            SizedBox(height: 5,),
            Expanded(
              child: ListView.builder(itemCount: 10,itemBuilder: (context, index){
                return InkWell(onTap: (){},
                  child: ListTile(
                    leading: Image.asset("assets/video_course_images/chapter_one.png"),
                    title: Text("How to practice Ho'oponopono", style: TextStyle(color: AppColors.white),),
                    subtitle: Text("Guide for you to ripe the fruits",style: TextStyle(color: AppColors.grey),),
                  ),
                );
              }),
            )

          ],
        ),
      ),
    );
  }
}
