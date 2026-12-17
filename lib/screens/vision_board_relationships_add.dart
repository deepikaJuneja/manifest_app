import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/selected_image_for_relationships_vision_board.dart';
import 'package:mpt_production/screens/selected_image_for_vision_board.dart';

import '../constants/app_colors.dart';
import 'home_screen.dart';

class VisionBoardRelationshipsAdd extends StatelessWidget {
   VisionBoardRelationshipsAdd({super.key});
ImagePicker _imagePicker = ImagePicker();
File? selectedRelationImage;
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
          "Create Relationships Vision Board",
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
        child: Column(
          children: [
            Text(
              "Choose from the Vision Board Category",
              style: TextStyle(color: AppColors.purple, fontSize: 20),
            ),
            SizedBox(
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
                  itemCount: AppConstants.relationshipsRelatedVisualPics.length,
                  itemBuilder: (context, index) {
                    AppConstants.relationshipsRelatedVisualPics[index];

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SelectedImageForVisionBoard(assetImage: AppConstants
                                .relationshipsRelatedVisualPics[index]
                                .visionBoardRelationshipsImagePath,
                            ),
                          ),
                        );
                      },
                      child: Card(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              AppConstants
                                  .relationshipsRelatedVisualPics[index]
                                  .visionBoardRelationshipsImagePath,
                              height: 80,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              AppConstants
                                  .relationshipsRelatedVisualPics[index]
                                  .visionBoardRelationshipsImageName,
                              style: TextStyle(fontSize: 20),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 10),
            //   child: InkWell(onTap: (){},
            //     child: Container(
            //       height: 100,
            //       decoration: BoxDecoration(
            //         color: Colors.purple,
            //         borderRadius: BorderRadius.circular(15),
            //       ),
            //       child: Center(
            //         child: InkWell(
            //           onTap: (){
            //             pickImageFromGallery(context);
            //           },
            // // return InkWell(onTap: (){
            // // Navigator.push(context, MaterialPageRoute(builder: (context)=> SelectedImageForVisionBoard()));
            // // },
            // // child: Card(
            // // child: Column(
            // // mainAxisAlignment: MainAxisAlignment.center,
            // // children: [
            // // Image.asset(
            // // AppConstants.relationshipsRelatedVisualPics[index].visionBoardRelationshipsImagePath,
            // // height: 80,
            // // ),
            // // const SizedBox(height: 10),
            // // Text(
            // // AppConstants.relationshipsRelatedVisualPics[index].visionBoardRelationshipsImageName,
            // // style: TextStyle(fontSize: 20),textAlign: TextAlign.center,
            // // ),
            // // ],
            // // ),
            // // ),
            // // ),
            //      // },
            // ),
            // ),
            // ),
            //   )
            // ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: InkWell(
                onTap: () {
                  print("image picker hit");
                  pickImageFromGallery(context);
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
                        Icon(Icons.upload, color: AppColors.white, size: 35),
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
    );
  }

   Future<void> pickImageFromGallery(context) async {
     final XFile? image = await _imagePicker.pickImage(
       source: ImageSource.gallery,
     );
     if (image == null) {
       print("No Image selected");
     } else {
       print("image hai ");
       selectedRelationImage = File(image.path);
       print(selectedRelationImage);
       Navigator.push(
         context,
         MaterialPageRoute(
           builder: (context) => SelectedImageForRelationshipsVisionBoard(
             selectedImage: selectedRelationImage,
           ),
         ),
       );
     }
   }
}
