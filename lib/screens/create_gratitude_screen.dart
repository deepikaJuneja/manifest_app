import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mpt_production/screens/gratitude_screen.dart';
import 'package:mpt_production/screens/home_screen.dart';


class CreateGratitudeScreen extends StatelessWidget {
  const CreateGratitudeScreen({super.key});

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
        title: Center(
          child: Text(
            "Create Gratitude",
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

      body: Center(
        child: Column(children: [
          Text("Add a new Gratitude Here", style: TextStyle(color: Colors.blue,fontSize: 25,fontWeight: FontWeight.bold),),
          Lottie.asset("assets/json_animations/thank_you_animation.json",height: 200),
          SizedBox(height: 10,),

          commonTextFiledGratitude(),



          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>GratitudeScreen()));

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

Widget commonTextFiledGratitude (){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.black
    ),child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Align(alignment: Alignment.topLeft,child: Text("Write your Gratitude Here",style: TextStyle(color: Colors.white, fontSize: 25,fontWeight: FontWeight.bold))),
          TextField(maxLines: 4,
            decoration: InputDecoration(
              hintText: "(example) I am grateful for my Dream Job That I have",
              hintStyle: TextStyle(color: Colors.grey, fontSize: 25),
            ),
          ),

        ],
      ),
    ),),
  );
}