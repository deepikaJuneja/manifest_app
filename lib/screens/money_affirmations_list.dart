import 'package:flutter/material.dart';
import 'package:mpt_production/models/app_constants.dart';

import 'affirmations_screen_one.dart';
import 'create_affirmations_screen.dart';

class MoneyAffirmationsList extends StatelessWidget {
  const MoneyAffirmationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tap to add"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: InkWell(onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAffirmationsScreen()));
      },
        child: ListView.separated(itemCount: AppConstants.moneyAffirmationList.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(AppConstants.moneyAffirmationList[index])
            );
          }, separatorBuilder: (BuildContext context, int index) { return Divider() ;},
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>AffirmationsScreenOne()));},
        child: Row(
          children: [
            IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>AffirmationsScreenOne()));
            }, icon: Icon(Icons.done,color: Colors.green,size: 40,))
          ],
        ),),

    );
  }
}
