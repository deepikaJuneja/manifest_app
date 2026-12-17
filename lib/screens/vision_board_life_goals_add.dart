import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/selected_image_for_life_goal.dart';



import '../constants/app_colors.dart';
import 'home_screen.dart';

class VisionBoardLifeGoalsAdd extends StatelessWidget {
   VisionBoardLifeGoalsAdd({super.key});
final ImagePicker _imagePicker = ImagePicker();
File? selectImage;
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
            "Create Life Goals Vision Board",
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
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    "Tap on image to select and write your visualisation",
                    style: TextStyle(color: AppColors.purple, fontSize: 20),
                  ),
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
                        // body: Column(
                        //   children: [
                        //     Text(
                        //       "Tap on image to select and write your visualisation",
                        //       style: TextStyle(color: Colors.purple, fontSize: 20),
                        //     ),
                        //     SizedBox(
                        //       height: 400,
                        //       child: Padding(
                        //         padding: const EdgeInsets.symmetric(horizontal: 30),
                        //         child: GridView.builder(
                        //           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        //             crossAxisCount: 2,
                        //             crossAxisSpacing: 12,
                        //             mainAxisSpacing: 12,
                        //
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: AppConstants.lifeGoalsRelatedVisualPics.length,
                      itemBuilder: (context, index) {

                        AppConstants.lifeGoalsRelatedVisualPics[index];
                        print('hello , ${AppConstants.lifeGoalsRelatedVisualPics[index].visionBoardLifeGoalsImagePath}');

                        return InkWell(onTap: () {
                          Navigator.push(
                              context, MaterialPageRoute(builder: (context) =>
                              SelectedImageForLifeGoal(assetImage: AppConstants
                                  .lifeGoalsRelatedVisualPics[index]
                                  .visionBoardLifeGoalsImagePath,
                              )));
                          AppConstants.lifeGoalsRelatedVisualPics[index];
                        },
                          // return InkWell(onTap: (){
                          //   Navigator.push(context, MaterialPageRoute(builder: (context)=>SelectedImageForLifeGoal()));
                          //
                          // },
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


                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 10),
                    //
                    //     child: Container(
                    //       height: 100,
                    //       decoration: BoxDecoration(
                    //         color: Colors.purple,
                    //         borderRadius: BorderRadius.circular(15),
                    //       ),
                    //       child: Center(
                    //         child: InkWell(
                    //           onTap: ()async{
                    //             await pickImageFromGallery(context);
                    //           },
                    //           child: Column(
                    //             children: [
                    //               Icon(Icons.upload, color: Colors.white,size: 35,),
                    //               Text(
                    //                 "Tap here to upload image from your gallery",
                    //                 style: TextStyle(color: Colors.white, fontSize: 20),
                    //                 textAlign: TextAlign.center,
                    //               ),
                    //
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),

                    // ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child:  InkWell(
                    onTap: ()async{
                      await pickImageFromGallery(context);
                    },
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.purple,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.upload, color: AppColors.white,size: 35,),
                            Text(
                              "Tap here to upload image from your gallery",
                              style: TextStyle(color: AppColors.white, fontSize: 20),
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
        )
    );
  }
   Future<void> pickImageFromGallery(context)async{
     final XFile? image =  await _imagePicker.pickImage(source: ImageSource.gallery);
     if (image == null){
       print("No image seleted");
     }else{
       selectImage = File(image.path);
       Navigator.push(context, MaterialPageRoute(builder: (context)=>SelectedImageForLifeGoal(selectedImage: selectImage)));
       print(selectImage);
     }
   }
}
