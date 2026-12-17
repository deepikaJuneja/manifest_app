import 'dart:async';

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mpt_production/constants/app_colors.dart';

import 'package:mpt_production/screens/learn_page.dart';
import 'package:mpt_production/screens/manifestation_tv.dart';
import 'package:mpt_production/screens/message_to_universe.dart';
import 'package:mpt_production/screens/notifications_page.dart';
import 'package:mpt_production/screens/privacy_policy.dart';
import 'package:mpt_production/screens/progress_page.dart';
import 'package:mpt_production/screens/terms_and_conditions.dart';
import 'package:mpt_production/screens/the_home_page.dart';
import 'package:mpt_production/screens/user_profile_page.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  TimeOfDay? selectedTime;

  Future<void> pickTime () async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  Future<void> sendEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'manifestationvidya@gmail.com', // 👈 your email
      query: Uri.encodeFull(
        'subject=Feedback&body=Hello, I want to share something...',
      ),
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw 'Could not launch email app';
    }
  }


  final navigationKey = GlobalKey<CurvedNavigationBarState>();

  int index = 0;

  final items = <Widget>[
    Icon(Icons.home, size: 30),
    Icon(Icons.local_library_rounded, size: 30),
    // Icon(Icons.auto_graph, size: 30),
    Icon(Icons.live_tv, size: 30),
    Icon(Icons.mark_chat_read, size: 30),
  ];

  final screens = [
    TheHomePage(),
    LearnPage(),
    // ProgressPage(),
    ManifestationTv(),
    MessageToUniverse()

  ];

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
    return SafeArea(
      top: false,
      child: Scaffold(
        extendBody: true,
        appBar: AppBar(
          centerTitle: false,
          title: Text(
            "Manifest on the Go",
            style: TextStyle(
              color: AppColors.purple900,
              fontWeight: FontWeight.bold,fontSize: 19
            ),
          ),
          actions: [
            IconButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>NotificationsPage()));
            }, icon: Icon(Icons.notifications_sharp)),
            ElevatedButton(
              style: ElevatedButton.styleFrom(shape: CircleBorder()),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>UserProfilePage()));
              },
              child: SizedBox(
                height: 30,
                width: 30,
                child: Image.asset("assets/icons/woman.png"),
              ),
            ),
          ],
        ),

        drawer: Drawer(
          backgroundColor: AppColors.grey900,
          child: Center(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(
                  child: DrawerHeader(
                    decoration: BoxDecoration(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: .center,
                          children: [
                            SizedBox(
                              height: 40,
                              width: 40,
                              child: CircleAvatar(
                                child: Image.asset("assets/icons/woman.png"),
                              ),
                            ),
                            Text(
                              "Sanjay Kumar",
                              style: TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              "sanjaykumar123@gmail.com",
                              style: TextStyle(color: AppColors.white),
                            ),
                            Text(
                              "Membership Type: Free",
                              style: TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      setPreferenceFullDrawerItem(
                        pickTimeMorning: pickTime,
                        pickTimeNight: pickTime
                      ),
                      SizedBox(height: 10),
                      drawerItemSingle(
                        itemName: "Privacy Policy",
                        itemIcon: Icons.book,
                        drawerIconCallback: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>PrivacyPolicy()));
                        },
                      ),
                      SizedBox(height: 10),
                      drawerItemSingle(
                        itemName: "Terms & Conditions",
                        itemIcon: Icons.book,
                        drawerIconCallback: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>TermsAndConditions()));
                        },
                      ),
                      SizedBox(height: 10),
                      drawerItemSingle(
                        itemName: "Message to Developer",
                        itemIcon: Icons.chat,
                        drawerIconCallback: sendEmail
                      ),
                      SizedBox(height: 10),
                      drawerItemSingle(
                        itemName: "Message to Universe",
                        itemIcon: Icons.mark_chat_read,
                        drawerIconCallback: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>MessageToUniverse()));
                        },
                      ),
                      SizedBox(height: 10),
                      drawerItemSingle(
                        itemName: "Share the App",
                        itemIcon: Icons.share,
                        drawerIconCallback: () {},
                      ),
                      SizedBox(height: 10),
                      drawerItemSingle(
                        itemName: "Rate us on Play Store",
                        itemIcon: Icons.star,
                        drawerIconCallback: () {},
                      ),
                      SizedBox(height: 10),
                      drawerItemSingle(
                        itemName: "Logout",
                        itemIcon: Icons.logout,
                        drawerIconCallback: () {},
                      ),
                      SizedBox(height: 10),
                      happyManifestingContainer(),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        bottomNavigationBar: CurvedNavigationBar(
          key: navigationKey,
          height: 60,
          items: items,
          index: index,
          backgroundColor: AppColors.transparent,
          onTap: (index) => setState(() => this.index = index),

        ),

        body: screens[index]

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

Widget courseThumbnail({required VoidCallback goToLearnPage}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15),
    child: InkWell(onTap: goToLearnPage,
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

Widget setPreferenceFullDrawerItem(
{
  required VoidCallback pickTimeMorning,
  required VoidCallback pickTimeNight,
}
    ) {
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
          drawerIconCallback: pickTimeMorning
        ),
        setPreferenceItemSingle(
          itemName: "Night Reminder",
          itemIcon: Icons.watch_later_outlined,
          drawerIconCallback: pickTimeNight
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

// time picker functions
