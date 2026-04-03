import 'package:flutter/material.dart';
import 'package:mpt_production/screens/home_screen.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            "Notifications",
            style: TextStyle(
              color: Colors.white,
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
      backgroundColor: Colors.black,
      body: Center(child: Text("Notifications",style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),),
    );
  }
}
