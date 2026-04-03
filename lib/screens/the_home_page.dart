import 'dart:async';


import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mpt_production/models/app_constants.dart';
import 'package:mpt_production/screens/learn_page.dart';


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
                  Color(0xFF6B46C1),
                  Color(0xFF4F46E5),
                  Color(0xFF2563EB),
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
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            " Used Days",
                            style: TextStyle(color: Colors.white),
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
                    child: Text(getFormattedDateTime(), style: TextStyle(color: Colors.white),),
                  ),
                ),
                SizedBox(height: 5),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFF3E5F5).withAlpha(200),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.purple.shade400,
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
                            color: Colors.purple.shade900,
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
                                          color: Colors.purple.shade500,
                                          blurRadius: 15,
                                        ),
                                      ],
                                      color: Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xFFF3E5F5),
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
                                              color: Colors.purple.shade900,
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
          style: TextStyle(color: Colors.white, fontSize: 17),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purpleAccent.shade400, Colors.purple.shade900],
            ),
            border: Border.all(color: Color(0xFFB8860B), width: 3),
            boxShadow: [
              BoxShadow(
                color: Color(0xFFB8860B),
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
                    color: Colors.white,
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
                        color: Color(0xFFB8860B),
                        fontSize: 18,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Text(
                      authorName,
                      style: TextStyle(
                        color: Colors.yellow,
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
                      backgroundColor: WidgetStatePropertyAll(Colors.black12),
                    ),
                    icon: Icon(Icons.share, color: Colors.white),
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
          color: Colors.white,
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
      color: Colors.white,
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
          border: BoxBorder.all(color: Colors.grey.shade800, width: 6),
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
      color: Colors.black,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(itemName, style: TextStyle(color: Colors.white, fontSize: 16)),
          IconButton(
            onPressed: drawerIconCallback,
            icon: Icon(itemIcon, color: Colors.blue),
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
      color: Colors.black,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(itemName, style: TextStyle(color: Colors.white, fontSize: 16)),
          IconButton(
            onPressed: drawerIconCallback,
            icon: Icon(itemIcon, color: Colors.blue),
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
      color: Colors.black,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      children: [
        Text(
          "Set Preferences",
          style: TextStyle(
            color: Colors.blue,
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
      decoration: BoxDecoration(color: Colors.black),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.auto_awesome, color: Colors.yellow),
            Text("Happy Manifesting", style: TextStyle(color: Colors.yellow)),
            Icon(Icons.auto_awesome, color: Colors.yellow),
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