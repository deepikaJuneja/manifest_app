import 'dart:async';


import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/learn_page.dart';

import '../constants/app_colors.dart';


class TheHomePage extends StatefulWidget {
  const TheHomePage({super.key});

  @override
  State<TheHomePage> createState() => _TheHomePageState();
}

class _TheHomePageState extends State<TheHomePage> {



  late Timer timer;
  String currentTime = '';


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    currentTime = getFormattedDateTime();

    timer = Timer.periodic(const Duration(seconds: 15), (_) {
      setState(() {
        currentTime = getFormattedDateTime();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(




      body: SingleChildScrollView(
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.purple_gradient,
                  AppColors.indigo_gradient,
                  AppColors.blue_gradient,
                ],
                // purple , indigo , blue
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      welcomeUserMessage(),
                      Row(
                        children: [
                          SizedBox(
                            height: 25,
                            width: 25,
                            child: Image.asset("assets/icons/fire.png"),
                          ),
                          Text(
                            "21",
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            " Used Days",
                            style: TextStyle(color: AppColors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(getFormattedDateTime(), style: TextStyle(color: AppColors.white),),
                  ),
                ),
                SizedBox(height: 5),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.light_purple.withAlpha(200),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: AppColors.purple400,
                        width: 3,
                      ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          "Practice Tools",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.purple900,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 10,
                            top: 25,
                            bottom: 0,
                          ),
                          child: SizedBox(
                            height: 275,
                            width: double.infinity,
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: AppConstants.toolConstants.length,
                              gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                mainAxisExtent: 60,
                              ),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>AppConstants.navigationWidget[index]));
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.purple,
                                          blurRadius: 15,
                                        ),
                                      ],
                                      color: AppColors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: AppColors.light_purple,
                                              borderRadius:
                                              BorderRadius.circular(16),
                                            ),
                                            height: 50,
                                            width: 50,
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Image.asset(
                                                AppConstants
                                                    .toolConstants[index]
                                                    .toolImagePath,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            AppConstants
                                                .toolConstants[index]
                                                .toolName,
                                            style: TextStyle(
                                              color: AppColors.purple900,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 8),
                dailyDoseOfInspiration(
                  quote: "What you are seeking is seeking you",
                  authorName: "Rumi",
                ),

                SizedBox(height: 8),

                commonLearnTitle(learnTitle: "Learn to Manifest"),

                courseThumbnail(navigateToLearn: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>LearnPage()));
                }),

                SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widgets

Widget dailyDoseOfInspiration({
  required String quote,
  required String authorName,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          " Your daily dose of inspiration",
          style: TextStyle(color: AppColors.white, fontSize: 17),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.purple400, AppColors.purple900],
            ),
            border: Border.all(color: AppColors.golden_shade, width: 3),
            boxShadow: [
              BoxShadow(
                color: AppColors.golden_shade,
                blurRadius: 15,
                offset: Offset(0, 5),
              ),
            ],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  quote,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 2),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "-",
                      style: TextStyle(
                        color: AppColors.golden_shade,
                        fontSize: 18,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Text(
                      authorName,
                      style: TextStyle(
                        color: AppColors.yellow,
                        fontSize: 18,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: .bottomRight,
                  child: IconButton(
                    onPressed: () {},
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(AppColors.black12),
                    ),
                    icon: Icon(Icons.share, color: AppColors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// Welcome Message , Welcome User

Widget welcomeUserMessage() {
  return Align(
    alignment: AlignmentGeometry.centerLeft,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Text(
        "Welcome, Sanjay",
        style: TextStyle(
          color: AppColors.white,
          fontSize: 19,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.left,
      ),
    ),
  );
}

Widget commonLearnTitle({required String learnTitle}) {
  return Text(
    learnTitle,
    style: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: AppColors.white,
    ),
  );
}

Widget courseThumbnail({required VoidCallback navigateToLearn}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    child: InkWell(onTap: navigateToLearn,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: BoxBorder.all(color: AppColors.grey800, width: 6),
        ),
        child: Image.asset(
          "assets/course_images/thumbnailforcourse.png",
          fit: BoxFit.contain,
        ),
      ),
    ),
  );
}

Widget drawerItemSingle({
  required String itemName,
  required IconData itemIcon,
  required VoidCallback drawerIconCallback,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.black,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(itemName, style: TextStyle(color: AppColors.white, fontSize: 16)),
          IconButton(
            onPressed: drawerIconCallback,
            icon: Icon(itemIcon, color: AppColors.blue),
          ),
        ],
      ),
    ),
  );
}

Widget setPreferenceItemSingle({
  required String itemName,
  required IconData itemIcon,
  required VoidCallback drawerIconCallback,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.black,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(itemName, style: TextStyle(color: AppColors.white, fontSize: 16)),
          IconButton(
            onPressed: drawerIconCallback,
            icon: Icon(itemIcon, color: AppColors.blue),
          ),
        ],
      ),
    ),
  );
}

Widget setPreferenceFullDrawerItem() {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.black,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      children: [
        Text(
          "Set Preferences",
          style: TextStyle(
            color: AppColors.blue,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        setPreferenceItemSingle(
          itemName: "Vibration",
          itemIcon: Icons.toggle_off,
          drawerIconCallback: () {},
        ),
        setPreferenceItemSingle(
          itemName: "Morning Reminder",
          itemIcon: Icons.watch_later_outlined,
          drawerIconCallback: () {},
        ),
        setPreferenceItemSingle(
          itemName: "Night Reminder",
          itemIcon: Icons.watch_later_outlined,
          drawerIconCallback: () {},
        ),
      ],
    ),
  );
}

Widget happyManifestingContainer() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: Container(
      decoration: BoxDecoration(color: AppColors.black),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.auto_awesome, color: AppColors.yellow),
            Text("Happy Manifesting", style: TextStyle(color: AppColors.yellow)),
            Icon(Icons.auto_awesome, color: AppColors.yellow),
          ],
        ),
      ),
    ),
  );
}

//date and time current
String getFormattedDateTime() {
  final now = DateTime.now();

  final datePart = DateFormat('MMM dd EEE').format(now).toUpperCase();
  final timePart = DateFormat('hh:mm a').format(now);
  final timeZone = DateTime.now().timeZoneName;

  return '$datePart | $timePart $timeZone';
}