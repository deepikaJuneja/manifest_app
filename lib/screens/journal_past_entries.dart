import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/journal_open_past_entries.dart';

import '../constants/app_colors.dart';

class JournalPastEntries extends StatelessWidget {
  const JournalPastEntries({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.light_blue,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        title: Text("Past Journal Entries"),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
          }, icon: Icon(Icons.home))
        ],
      ),


      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cream_color,
          ),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 20,),
                Text("Here datewise Journal Entries for View and Edit", style: TextStyle(color: AppColors.black,fontSize: 16),),
                SizedBox(height: 10,),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>JournalOpenPastEntries()));},child: customListTile()),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
                customListTile(),
              ],
        
            ),
          ),
        ),
      ),
    );
  }
}

Widget customListTile (){
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Column(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),

            color: AppColors.white
          ),
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.black),
                borderRadius: BorderRadius.circular(15),
                color: AppColors.white
              ),
              child: Column(children: [
                SizedBox( height: 50,
                  child: Row(crossAxisAlignment: .center,children: [
                    Text("03-March-2026",style: TextStyle(color: AppColors.indigo, fontWeight: FontWeight.bold),),
                    SizedBox(width: 15,),
                    Text("This Widget takes first two lines of \nthe Journal Entries"),
                  ],),
                ),

              ],),
            ),
          ),
        ),
        Divider()
      ],
    ),
  );
}