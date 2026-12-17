import 'package:flutter/material.dart';
import 'package:mpt_production/screens/create_gratitude_screen.dart';
import 'package:mpt_production/screens/home_screen.dart';

import '../constants/app_colors.dart';

class MyGratitude extends StatefulWidget {
  const MyGratitude({super.key});

  @override
  State<MyGratitude> createState() => _MyGratitudeState();
}

class _MyGratitudeState extends State<MyGratitude> {

  int initialCount = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey900,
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
            "My Gratitude",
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
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 30),
              Text(
                "My Gratitude",
                style: TextStyle(color: AppColors.purple, fontSize: 35),
              ),
              SizedBox(height: 30),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: AppColors.black,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "Speak your Gratitude out loud. Then feel the emotions of being grateful",
                    style: TextStyle(color: AppColors.grey, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [AppColors.indigo300, AppColors.purple100],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      SizedBox(height: 15),
                      SizedBox(
                        height: 150,
                        width: double.infinity,
                        child: Center(
                          child: Text(
                            "I am grateful for the new opportunities that today brings",
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateGratitudeScreen()));
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.yellow,
                                foregroundColor: AppColors.purple
                            ),
                            icon: Icon(
                              Icons.edit_calendar_rounded,

                            ),
                            label: Text(
                              "Edit",
                            ),
                          ),
                        ],
                      ),

                      SizedBox(width: 50,),
                      ElevatedButton.icon(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.orange,
                            foregroundColor: AppColors.purple
                        ),
                        icon: Icon(Icons.delete),
                        label: Text(
                          "Delete",

                        ),
                      ),
                    ],
                  ),
                ],
              ),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (initialCount > 1) {
                      initialCount--;
                    } else {
                      initialCount = 3;
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.purple,
                  shape: CircleBorder(),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Text(
                    "$initialCount",
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 110,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
