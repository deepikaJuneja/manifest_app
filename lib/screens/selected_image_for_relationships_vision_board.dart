import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart' as firebase_core;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:mpt_production/screens/vision_board_screen.dart';

import '../constants/app_colors.dart';
import 'home_screen.dart';

class SelectedImageForRelationshipsVisionBoard extends StatelessWidget {
  SelectedImageForRelationshipsVisionBoard({
    super.key,
    this.assetImage = "",
    this.selectedImage,
  });
  File? selectedImage;
  String assetImage;
  TextEditingController titleTextEditingController = TextEditingController();
  TextEditingController descriptionTextEditingController =
      TextEditingController();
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
          "Selected Image for Relationships Vision Board",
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
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                Text(
                  "Write your feelings for the Image you see",
                  style: TextStyle(color: AppColors.purple, fontSize: 20),
                ),
                Column(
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
                          child: Center(
                            child:  assetImage.isEmpty ? Image.file(selectedImage!):Image.asset(assetImage),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: titleTextEditingController,
                      maxLines: 1,
                      decoration: InputDecoration(
                        hint: Text("Title", style: TextStyle(color: AppColors.grey)),
        
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      controller: descriptionTextEditingController,
                      maxLines: 10,
                      decoration: InputDecoration(
                        hint: Text(
                          "Write the TFAB for the image that you have selected",
                          style: TextStyle(color: AppColors.grey),
                        ),
        
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                foregroundColor: AppColors.white,
                                backgroundColor: AppColors.green,
                              ),
                              child: InkWell(
                                onTap: ()async {
                                  var storage =  FirebaseStorage.instance ;
                                  var currentTime = DateTime.now().millisecondsSinceEpoch;
                                  var storageRef = storage.ref().child("vision Image/IMG-$currentTime.jpg");
                                  try{
                                    await storageRef.putFile(selectedImage!);
                                  } on firebase_core.FirebaseException catch(e){
                                    print(e);
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message!)));
        
                                  }
                                  String imageUrl = await storageRef.getDownloadURL();
                                  print('Image URL: $imageUrl');
                                  FirebaseFirestore firestore = FirebaseFirestore.instance;
                                  firestore.collection("lifeGoal").add({
                                    "image":selectedImage
                                  });
        
        
        
                                  CollectionReference ref = FirebaseFirestore.instance.collection('selectedImageforLifeGoal');
                                  ref.add({
                                    "title":titleTextEditingController.text.toString(),
                                    "description": descriptionTextEditingController.text.toString(),
                                    "image":imageUrl
                                  });
                                  print("ref$ref" );
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Icon(Icons.save),
                                    SizedBox(width: 5),
                                    Text("Save"),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 50),
                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                foregroundColor: AppColors.white,
                                backgroundColor: AppColors.red,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(Icons.cancel),
                                  SizedBox(width: 5),
                                  Text("Cancel"),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
