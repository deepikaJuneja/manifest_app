import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/affirmations_screen_one.dart';
import 'package:mpt_production/screens/home_screen.dart';

class CreateAffirmationsScreen extends StatelessWidget {
   CreateAffirmationsScreen({super.key});
  TextEditingController affirmationTxtEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey.shade900,
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Text(
                    "Create Affirmation",
                    style: TextStyle(
                      color: Colors.purple,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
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
              Center(
                child: Lottie.asset(
                  "assets/json_animations/Meditation.json",
                  height: 200,
                ),
              ),
              TextField(
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                maxLines: 2,
                style: TextStyle(color: Colors.white),
                controller: affirmationTxtEditingController,
                decoration: InputDecoration(

                  hintText:  "Type your Affirmation here manually...",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                ),

              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  CollectionReference affirmationcollection = FirebaseFirestore
                      .instance
                      .collection('affirmation');
                  affirmationcollection.add({
                    "affirmationTxt": affirmationTxtEditingController.text.toString(),
                  });

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AffirmationsScreenOne(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: Text("Done"),
              ),
              SizedBox(height: 10),
              Text(
                "Or choose from below pre-made affirmations :",
                style: TextStyle(
                  color: Colors.purple,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 0,
                  mainAxisSpacing: 15,
                  mainAxisExtent: 260,
                ),
                itemCount: AppConstants.affirmationCategoryConstants.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AppConstants.premadeAffirmationWidget[index],
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, right: 7),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.purple,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Image.asset(
                                AppConstants
                                    .affirmationCategoryConstants[index]
                                    .affirmationCategoryImagePath,
                                fit: BoxFit.fitWidth,
                              ),
                              Container(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 5,
                                    horizontal: 5,
                                  ),
                                  child: Text(
                                    AppConstants
                                        .affirmationCategoryConstants[index]
                                        .affirmationCategoryName,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget stackPhoto() {
  return Stack(
    children: [
      Image.asset("assets/course_images/money_affirmations_pic.png"),
      Positioned(
        top: 320,
        bottom: 20,
        child: Text(
          "Money Affirmations",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
    ],
  );
}
