import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:mpt_production/screens/create_affirmations_screen.dart';
import 'package:mpt_production/screens/home_screen.dart';

import '../constants/app_colors.dart';

class AffirmationsScreenOne extends StatelessWidget {
  AffirmationsScreenOne({super.key});
  FirebaseFirestore firestore = FirebaseFirestore.instance;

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
        title: Text(
          "Affirmations",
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
      body: FutureBuilder(
        future: firestore.collection('affirmation').get(),
        builder: (context, snapshot) {
          //
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No data'));
          }
          // print("Data: ${snapshot.data!.docs.length}");
          // print("data show ,${snapshot.data!.docs[0]["affirmationTxt"]}");
          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                child: Card(
                  child: ListTile(
                    title: Text(
                      snapshot.data!.docs[index]["affirmationTxt"],
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),

      // Center(
      //   child: SingleChildScrollView(
      //     child: Column(
      //       children: [
      //         Text(
      //           "Create or Choose your Affirmation and start affirming",
      //           style: TextStyle(color: Colors.blue),
      //         ),
      //         commonTile(
      //           myAffirmation: "I am a magnet for wealth and prosperity",
      //         ),
      //         commonTile(
      //           myAffirmation: "I am financially free and living my best life",
      //         ),
      //         commonTile(myAffirmation: "I am living healthy lifestyle"),
      //         commonTile(myAffirmation: "I am ready to receive the abundance"),
      //         commonTile(myAffirmation: "I am a Billionaire"),
      //         commonTile(myAffirmation: "I just love being rich"),
      //         commonTile(myAffirmation: "I am surrounded by the abundance"),
      //         commonTile(myAffirmation: "I receive Rs. 100,000.00 per day"),
      //       ],
      //     ),
      //   ),
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  CreateAffirmationsScreen(),
            ),
          );
        },
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.purple,
        child: Icon(Icons.add),
      ),
    );
  }
}

// common widgets

Widget commonTile({required String myAffirmation}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    child: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Text(
          myAffirmation,
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    ),
  );
}
