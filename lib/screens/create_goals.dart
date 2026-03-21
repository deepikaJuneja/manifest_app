import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mpt_production/screens/goals_screen.dart';


import 'package:mpt_production/screens/home_screen.dart' show HomeScreen;

class CreateGoals extends StatelessWidget {
  const CreateGoals({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        title: Center(
          child: Text(
            "Create Goals",
            style: TextStyle(
              color: Colors.purple,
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
            icon: Icon(Icons.home, color: Colors.white),
          ),
        ],
      ),
      backgroundColor: Colors.grey.shade900,
      body: Center(
        child: Column(children: [
          Text("Add a new Goal Here", style: TextStyle(color: Colors.blue,fontSize: 25,fontWeight: FontWeight.bold),),
          Lottie.asset("assets/json_animations/planning_animation.json",height: 200),
          SizedBox(height: 10,),
          commonTextFiledGoal(),
          SizedBox(height: 10,),
          commonTextFiledActionToAchieveGoal(),
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>GoalsScreen()));

            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,

            ),
            child: Text("Done"),
          )

          
        ],
          
        ),
      ),
    );
  }
}

// Common Widgets

Widget commonTextFiledGoal (){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: Colors.black
    ),child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Align(alignment: Alignment.topLeft,child: Text("Write your Goal Here",style: TextStyle(color: Colors.white, fontSize: 25,fontWeight: FontWeight.bold))),
          TextField(maxLines: 4,
            decoration: InputDecoration(
              hintText: "(example) By June 2026 I will have earned USD 500000.00 ",
              hintStyle: TextStyle(color: Colors.grey, fontSize: 25),
            ),
          ),

        ],
      ),
    ),),
  );
}

Widget commonTextFiledActionToAchieveGoal (){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.black
    ),child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Align(alignment: Alignment.topLeft,child: Text("Write here Action plan to achieve it",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold))),
          TextField(maxLines: 4,
            decoration: InputDecoration(
              hintText: "(example) to achieve this I am ready to work restlessly and take help of everybody who can contribute positively in the same. I am ready to believe that everything is possible. ",
              hintStyle: TextStyle(color: Colors.grey, fontSize: 20),
            ),
          )
        ],
      ),
    ),),
  );
}
