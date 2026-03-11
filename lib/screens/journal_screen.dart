import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mpt_production/screens/home_screen.dart';
import 'package:mpt_production/screens/journal_past_entries.dart';

class JournalScreen extends StatelessWidget {
  JournalScreen({super.key});

  DateTime now = DateTime.now();
  late String formattedDate = DateFormat('dd-MMMM-yyyy').format(now);
  

  TextEditingController noteTextEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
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
              colors: [Colors.purple, Colors.blue, Colors.indigo],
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
                    color: Color(0xFFF4E2C6),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Text(
                          formattedDate,
                          style: TextStyle(color: Colors.black),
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
                              color: Colors.white,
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
                                  hintStyle: TextStyle(color: Colors.grey),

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
                              onPressedElevatedButton: () async{

                                CollectionReference journalNotes = FirebaseFirestore.instance.collection("journal");
                                await journalNotes.add({
                                  "notes": noteTextEditingController.text.toString(),
                                });
                                noteTextEditingController.text = "";
                              },
                              elevatedButtonName: "Save",
                              elevatedButtonBackgroundColor: Colors.green,
                              elevatedButtonForegroundColor: Colors.white,
                            ),
                            commonElevatedButton(
                              iconForElevatedButton:
                                  Icons.edit_calendar_rounded,
                              onPressedElevatedButton: () {},
                              elevatedButtonName: "Edit",
                              elevatedButtonBackgroundColor: Colors.yellow,
                              elevatedButtonForegroundColor: Colors.black,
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
                          elevatedButtonBackgroundColor: Colors.brown,
                          elevatedButtonForegroundColor: Colors.white,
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
