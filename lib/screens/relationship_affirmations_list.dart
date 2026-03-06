import 'package:flutter/material.dart';

import '../models/app_constants.dart';
import 'affirmations_screen_one.dart';
import 'create_affirmations_screen.dart';

class RelationshipAffirmationsList extends StatelessWidget {
  const RelationshipAffirmationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tap to add"),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
      body: InkWell(onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAffirmationsScreen()));
      },
        child: ListView.separated(itemCount: AppConstants.spAffirmationList.length,
          itemBuilder: (context, index) {
            return ListTile(
                title: Text(AppConstants.spAffirmationList[index])
            );
          }, separatorBuilder: (BuildContext context, int index) { return Divider() ;},
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>AffirmationsScreenOne()));},
        child: Row(
          children: [
            SizedBox(),
            IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>AffirmationsScreenOne()));
            }, icon: Icon(Icons.done,color: Colors.green,size: 40,))
          ],
        ),),
    );
  }
}
