import 'dart:ffi';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mpt_production/models/app_constants.dart';


import 'package:mpt_production/screens/selected_image_for_career_vision_board.dart';



import 'home_screen.dart';

class VisionBoardCareerAdd extends StatelessWidget {
   VisionBoardCareerAdd({super.key});
ImagePicker _imagePicker = ImagePicker();
File? selectedphoto;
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
          "Create Career Vision Board",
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
      body: Column(
        children: [
          Text(
            "Choose from the Vision Board Category",
            style: TextStyle(color: Colors.purple, fontSize: 20),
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
                itemCount: AppConstants.careerRelatedVisualPics.length,
                itemBuilder: (context, index) {
                  final category =
                  AppConstants.careerRelatedVisualPics[index];

                  return InkWell(onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> SelectedImageForCareerVisionBoard()));
                  },
                    child: Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            category.visionBoardCareerImagePath,
                            height: 80,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            AppConstants.careerRelatedVisualPics[index].visionBoardCareerPicName,
                            style: TextStyle(fontSize: 18),textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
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
                        InkWell(
                          onTap: (){
                           pickImageFromGallery(context);
                          },
                          child: Text(
                            "Tap here to upload image from your gallery",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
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
    );
  }

Future<void> pickImageFromGallery(context)async{
   final XFile? image =  await _imagePicker.pickImage(source: ImageSource.gallery);
   if(image == null){
     print("No Image selected");
   }else{
     selectedphoto = File(image.path);
     Navigator.push(context, MaterialPageRoute(builder: (context)=>SelectedImageForCareerVisionBoard(selectedImage: selectedphoto)));

   }
}
}
