import 'package:flutter/material.dart';
import 'package:mpt_production/screens/create_affirmations_screen.dart';
import 'package:mpt_production/screens/home_screen.dart';

class AffirmationsScreenOne extends StatelessWidget {
  const AffirmationsScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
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
          "Affirmations",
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
      body: Center(
        child: Column(
          children: [
            Text(
              "Create or Choose your Affirmation and start affirming",
              style: TextStyle(color: Colors.blue),
            ),
            commonTile(
              myAffirmation: "I am a magnet for wealth and prosperity",
            ),
            commonTile(
              myAffirmation: "I am financially free and living my best life",
            ),
            commonTile(myAffirmation: "I am living healthy lifestyle"),
            commonTile(myAffirmation: "I am ready to receive the abundance"),
            commonTile(myAffirmation: "I am a Billionaire"),
            commonTile(myAffirmation: "I just love being rich"),
            commonTile(myAffirmation: "I am surrounded by the abundance"),
            commonTile(myAffirmation: "I receive Rs. 100,000.00 per day"),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAffirmationsScreen()));
        },
        foregroundColor: Colors.white,
        backgroundColor: Colors.purple,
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
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Text(
          myAffirmation,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    ),
  );
}
