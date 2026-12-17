import 'package:flutter/material.dart';
import 'package:mpt_production/screens/create_goals.dart';
import 'package:mpt_production/screens/home_screen.dart';

import '../constants/app_colors.dart';

class ManifestGoals extends StatefulWidget {
   ManifestGoals({super.key});



  @override
  State<ManifestGoals> createState() => _ManifestGoalsState();
}

class _ManifestGoalsState extends State<ManifestGoals> {

  int initialCount =3;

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
          "Manifesting my Goals",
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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 10),
                Text("My Goals", style: TextStyle(
                  color: AppColors.purple,
                  fontSize: 35,
                ),),
                SizedBox(height: 30,),
                Container(decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: AppColors.black
                ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text("Speak your goal out loud. Then visualize it clearly and feel the emotions of already having achieved it.",style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 16
                    ),textAlign: TextAlign.center,),
                  ),
                ),
                SizedBox(height: 30,),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(colors: [AppColors.indigo300,AppColors.purple100])
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        SizedBox(height: 15),
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            "I have achieved the target assigned to me",
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Divider(),
                        SizedBox(height: 15),
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            "I have done meeting with 250 clients and almost 90% of them have contributed to my business and due to this I could achieve the target",
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Row(
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateGoals()));
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.yellow,
                                  foregroundColor: AppColors.purple
                              ),
                              icon: Icon(
                                Icons.edit_calendar_rounded,
          
                              ),
                              label: Text(
                                "Edit",
                              ),
                            ),
                          ],
                        ),
          
                        SizedBox(width: 50,),
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.orange,
                              foregroundColor: AppColors.purple
                          ),
                          icon: Icon(Icons.delete),
                          label: Text(
                            "Delete",
          
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                ElevatedButton(onPressed: (){
                  setState(() {
                    if (initialCount >1){
                       initialCount--;
                    } else {
                      initialCount =3;
                    }
          
                  });
                }, style: ElevatedButton.styleFrom(backgroundColor: AppColors.purple,
                  shape: CircleBorder(
                  )
                ),child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Text("$initialCount",style: TextStyle(
                    color: AppColors.white, fontSize: 110, fontWeight: FontWeight.bold
                  ),),
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
