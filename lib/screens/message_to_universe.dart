import 'package:flutter/material.dart';
import 'package:mpt_production/screens/history_messages_sent_to_universe.dart';
import 'package:mpt_production/screens/home_screen.dart';

import '../constants/app_colors.dart';

class MessageToUniverse extends StatelessWidget {
  const MessageToUniverse({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      backgroundColor: AppColors.blue,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentGeometry.topLeft,
                  end: AlignmentGeometry.bottomRight,
                  colors: [
                   AppColors.indigo_gradient,
                   AppColors.blue900,
                   AppColors.cyan,
                   AppColors.blue_gradient,
                  ],
                ),
              ),
              child: Column(children: [
                SizedBox(height: 50,),
          
                Text("Message to the Universe",style: TextStyle(color: AppColors.white,fontSize: 28,fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                Text("Type your intentions and send them out",style: TextStyle(color: AppColors.white,fontSize: 16),),
                SizedBox(height: 5,),
          
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.grey900
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: TextField(
                        maxLines: 15,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: '(example) Dear Universe, \n I am here to ask your for .....',
                          fillColor: AppColors.black,
                          hintStyle: TextStyle(color: AppColors.white, fontSize: 18),
                        ),
                        style: TextStyle(color: AppColors.white, fontSize: 18),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green,
                    foregroundColor: AppColors.white
                  ),child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                    Icon(Icons.send,color: AppColors.yellow,),
                    Text("Send to Universe",style: TextStyle(color: AppColors.white, fontSize: 20),),
                    Icon(Icons.sunny,color: AppColors.yellow,),
                  ],)),
                ),
          
                SizedBox(height: 10,),
          
          
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>HistoryMessagesSentToUniverse()));
                  }, style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.indigo,
                      foregroundColor: AppColors.white
                  ),child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [
          
                    Text("Sent Messages",style: TextStyle(color: AppColors.white, fontSize: 20),),
                  ],)),
                )
          
              ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
