import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';

import '../constants/app_colors.dart';

class HoponoponoScreen extends StatefulWidget {
  const HoponoponoScreen({super.key});

  @override
  State<HoponoponoScreen> createState() => _HoponoponoScreenState();
}

class _HoponoponoScreenState extends State<HoponoponoScreen> {

  List<String> phrases = [
    "I'm Sorry",
    "Please Forgive Me",
    "Thank You",
    "I Love You"
  ];

  int index = 0;
  int count = 0;

  void nextPhrase() {
    setState(() {
      count++;

      if (index < phrases.length - 1) {
        index++;
      } else {
        index = 0;
      }
    });
  }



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
            "Practice Ho'oponopono",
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
      body: Center(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 30,),
            Text("Healing and purification for Manifestation",style: TextStyle(
              color: AppColors.blue,fontSize: 18
            ),),
            SizedBox(height: 10,),
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColors.black,
              ),
              child: Center(
                child: Text(
                  phrases[index],
                  style: const TextStyle(
                    fontSize: 40,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Count of Repetitions: $count",
              style: const TextStyle(
                fontSize: 20,
                color: AppColors.white,
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: nextPhrase,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.purple,
                  foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 15),
              ),

              child: const Text(
                "Start \nPracticing",
                style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),textAlign: .center,
              ),
            ),

          ],
        ),
      ),),
    );
  }
}
