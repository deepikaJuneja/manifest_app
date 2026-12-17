

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/journal_past_entries.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../constants/app_colors.dart';

class JournalScreen extends StatelessWidget {
  JournalScreen({super.key});

  DateTime now = DateTime.now();
  late String formattedDate = DateFormat('dd-MMMM-yyyy').format(now);
  String currentUserId = "";
  TextEditingController noteTextEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.light_blue,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text("Journal"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            icon: Icon(Icons.home),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.purple_gradient,
                AppColors.blue_gradient,
                AppColors.indigo_gradient,
              ],
            ),
          ),
          child: Column(
            children: [
              SizedBox(height: 30),

              Center(
                child: Container(
                  height: 726,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusDirectional.only(
                      topEnd: Radius.circular(20),
                      topStart: Radius.circular(20),
                    ),
                    color: AppColors.cream_color,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Text(
                          formattedDate,
                          style: TextStyle(color: AppColors.black),
                        ),
                        Text(
                          "* Daily Journal *",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: TextField(
                                onTapOutside: (event) {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                controller: noteTextEditingController,
                                decoration: InputDecoration(
                                  hint: Text("Write your Journal here..."),
                                  hintStyle: TextStyle(color: AppColors.grey),

                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),

                                maxLines: 17,
                              ),
                            ),
                          ),
                        ),


                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            commonElevatedButton(
                              iconForElevatedButton: Icons.save,
                              onPressedElevatedButton: () async {
                                if (noteTextEditingController.text.trim().isEmpty) {
                                  print("notes not be empty");
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Please add note")),
                                  );
                                }
                                else {
                                 // print("save btn");
                                  addNote(context);
                                  // // currentUserId = FirebaseAuth.instance.currentUser!.uid;
                                  // // print("currentUserID = $currentUserId");
                                  // showDialog(
                                  //   context: context,
                                  //   builder: (context) {
                                  //     return AlertDialog(
                                  //       title: Text(
                                  //         "notes are added successfully ",
                                  //       ),
                                  //     );
                                  //   },
                                  // );
                                   CollectionReference journalNotes = FirebaseFirestore
                                       .instance.collection("journal");
                                  // await journalNotes.add({
                                  //   "notes": noteTextEditingController.text
                                  //       .toString(),
                                  // });
                                  //   print("successfully added");
                                  // noteTextEditingController.text = "";
                                  DocumentSnapshot snapshot = await journalNotes.doc("QE2oJQpk8HiCqq7YLMDb").get();
                                      print("Saved notes: '${snapshot['notes']}'");
                                };
                              },


                              elevatedButtonName: "Save",
                              elevatedButtonBackgroundColor: AppColors.green,
                              elevatedButtonForegroundColor: AppColors.white,
                            ),
                            commonElevatedButton(
                              iconForElevatedButton:
                                  Icons.edit_calendar_rounded,
                              onPressedElevatedButton: () {},
                              elevatedButtonName: "Edit",
                              elevatedButtonBackgroundColor: AppColors.yellow,
                              elevatedButtonForegroundColor: AppColors.black,
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                        commonElevatedButton(
                          iconForElevatedButton:
                              Icons.my_library_books_outlined,
                          onPressedElevatedButton: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => JournalPastEntries(),
                              ),
                            );
                          },
                          elevatedButtonName: "View Past Entries",
                          elevatedButtonBackgroundColor: AppColors.brown,
                          elevatedButtonForegroundColor: AppColors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  // save current time in local (shared prefrence)

//   Future<void> addNote(context)async{
// SharedPreferences prefes = await SharedPreferences.getInstance(); // shared prefrence create kiya
// // check krna h last save time
//  int? currentTime =  prefes.getInt("LastNoteAdd"); // last noted kb add hua
//  print("currentTime,$currentTime");
//  if(currentTime != null){// last note first time null hoga and then save directly
//    print("check time ");
//   DateTime lastDate =  DateTime.fromMillisecondsSinceEpoch(currentTime); // int converted to date time
//   Duration diff = DateTime.now().difference(lastDate);
//   print("check diff");
//   if(diff.inHours < 24){
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You can only add one note every 24 hours")));
//     print("You can only add one note every 24 hours");
//     return;
//   }
//  }
//  print("print save ho rha h kya call");
//     await FirebaseFirestore.instance.collection("journal").add({
//       "notes": noteTextEditingController.text,
//       "createdAt": Timestamp.now(),
//     });
//
// // 3. Save current time locally for next check
//     await prefes.setInt("LastNoteAdd", DateTime.now().millisecondsSinceEpoch);
//
//     print("Note added successfully");
//     noteTextEditingController.clear();
//   }
  Future<void> addNote(BuildContext context) async {
    SharedPreferences prefes = await SharedPreferences.getInstance();

    int? currentTime = prefes.getInt("LastNoteAdd");
    print("currentTime: $currentTime");

    if (currentTime != null) {
      DateTime lastDate = DateTime.fromMillisecondsSinceEpoch(currentTime);
      Duration diff = DateTime.now().difference(lastDate);
      print("Difference in hours: ${diff.inHours}");

      if (diff.inHours < 24) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("You can only add one note every 24 hours")),
        );
        return;
      }
    }

    if (noteTextEditingController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please add note")),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance.collection("journal").add({
        "notes": noteTextEditingController.text,
        "createdAt": Timestamp.now(),
      });

      await prefes.setInt("LastNoteAdd", DateTime.now().millisecondsSinceEpoch);

      print("Note added successfully");
      noteTextEditingController.clear();
    } catch (e) {
      print("Error adding note: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save note")),
      );
    }
  }

 }

Widget commonElevatedButton({
  required VoidCallback onPressedElevatedButton,
  required String elevatedButtonName,
  required Color elevatedButtonBackgroundColor,
  required Color elevatedButtonForegroundColor,
  required IconData iconForElevatedButton,
}) {
  return ElevatedButton(
    onPressed: onPressedElevatedButton,
    style: ElevatedButton.styleFrom(
      backgroundColor: elevatedButtonBackgroundColor,
      foregroundColor: elevatedButtonForegroundColor,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(iconForElevatedButton, size: 30),
        SizedBox(width: 10),
        Text(
          elevatedButtonName,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

Widget selectTextColor({required Color textColor}) {
  return IconButton(
    onPressed: () {},
    icon: Icon(Icons.circle, color: textColor),
  );



}
