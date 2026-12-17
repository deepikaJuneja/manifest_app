import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:mpt_production/screens/create_affirmations_screen.dart';

import '../constants/app_colors.dart';
import '../models/app_constants.dart';
import 'affirmations_screen_one.dart';

class MeAndMyLifeAffirmationsList extends StatelessWidget {
  const MeAndMyLifeAffirmationsList({super.key});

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
      body: ListView.separated(
        itemCount: AppConstants.lifeAffirmationList.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              CollectionReference affirmationcollection = FirebaseFirestore
                  .instance
                  .collection('affirmation');
              affirmationcollection.add({
                "affirmationTxt": AppConstants.lifeAffirmationList[index],
              });

              showDialog(
                context: context,
                builder: (dialogContext) {
                  return AlertDialog(
                    title: Text("Affirmation added Successfully"),
                    actions: [TextButton(onPressed: () {
                      Navigator.pop(dialogContext);
                      Navigator.pop(context);
                    }, child: Text("OK"))],

                  );
                },
              );
            },
            child: ListTile(
              title: Text(AppConstants.lifeAffirmationList[index]),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider();
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AffirmationsScreenOne()),
          );
        },
        child: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AffirmationsScreenOne(),
                  ),
                );
              },
              icon: Icon(Icons.done, color: AppColors.green, size: 40),
            ),
          ],
        ),
      ),
    );
  }
}
