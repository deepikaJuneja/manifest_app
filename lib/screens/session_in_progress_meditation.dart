import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';

class SessionInProgressMeditation extends StatelessWidget {
  const SessionInProgressMeditation({super.key});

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
            "Session in Progress",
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
      body: Center(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(children: [
          SizedBox(height: 30,),
          Container(decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),

          ),child: Image.asset("assets/guided_meditation/meditation_man_vid1.png"),),
          SizedBox(height: 10,),
          Text("Day-1 : 10 MIN Guided Meditation To Clear Your Mind & Start New Positive Habits", style: TextStyle(color: Colors.white,fontSize: 20),),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple,foregroundColor: Colors.white),child: Text("PAUSE/RESUME",style: TextStyle(fontSize: 20),)),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple,foregroundColor: Colors.white),child: Text("END SESSION",style: TextStyle(fontSize: 20),)),
        ],
        ),
      ),
      ),

    );
  }
}
