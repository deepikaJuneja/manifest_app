import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';

import '../constants/app_colors.dart';

class HistoryMessagesSentToUniverse extends StatelessWidget {
  const HistoryMessagesSentToUniverse({super.key});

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
          "Sent Messages to the Universe",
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
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                commonHistoryMessage(dayAndTime: "Today : 11:11 AM", messageSentToTheUniverse: "Dear Universe, \n I want the Healthy Life and Wealthy Lifestyle"),
            
                commonHistoryMessage(dayAndTime: "Yesterday : 12:12 PM", messageSentToTheUniverse: "Dear Universe \n I want the Peace and Satisfaction"),
            
                commonHistoryMessage(dayAndTime: "Jan 01, 2026 : 12:12 PM", messageSentToTheUniverse: "Dear Universe \n I want the Peace and Satisfaction"),
                commonHistoryMessage(dayAndTime: "Jan 01, 2026 : 12:12 PM", messageSentToTheUniverse: "Dear Universe \n I want the Peace and Satisfaction"),
                commonHistoryMessage(dayAndTime: "Jan 01, 2026 : 12:12 PM", messageSentToTheUniverse: "Dear Universe \n I want the Peace and Satisfaction"),
                commonHistoryMessage(dayAndTime: "Jan 01, 2026 : 12:12 PM", messageSentToTheUniverse: "Dear Universe \n I want the Peace and Satisfaction"),
                commonHistoryMessage(dayAndTime: "Jan 01, 2026 : 12:12 PM", messageSentToTheUniverse: "Dear Universe \n I want the Peace and Satisfaction"),
                commonHistoryMessage(dayAndTime: "Jan 01, 2026 : 12:12 PM", messageSentToTheUniverse: "Dear Universe \n I want the Peace and Satisfaction"),
            
            
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//Common Widgets

Widget commonHistoryMessage ({required String dayAndTime,
required String messageSentToTheUniverse}){
  return  Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        Container(
          decoration: BoxDecoration(),
          width: double.infinity,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.blue50),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(dayAndTime),
                      IconButton(onPressed: (){}, icon: Icon(Icons.delete,color: AppColors.red,))
                    ],
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.white),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    messageSentToTheUniverse,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10,)
      ],
    ),
  );
}