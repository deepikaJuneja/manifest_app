import 'package:flutter/material.dart';
import 'package:mpt_production/shared_widgets/text_with_icon.dart';

class SocialMediaButton extends StatefulWidget {
  SocialMediaButton({super.key});

  @override
  State<SocialMediaButton> createState() => _SocialMediaButtonState();
}

class _SocialMediaButtonState extends State<SocialMediaButton> {
  int selectedIndex = 0;

  List<BottomNavigationBarItem> bottomBar = [
    BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: "Videos"),
    BottomNavigationBarItem(
      icon: Icon(Icons.unarchive_sharp),
      label: "Universe",
    ),
    BottomNavigationBarItem(icon: Icon(Icons.gas_meter), label: "Ho'opo"),
  ];
  List<Color> colorList = [Colors.pink, Colors.blue, Colors.green, Colors.teal];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorList[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: bottomBar,
        currentIndex: selectedIndex,
        selectedItemColor: Colors.indigoAccent,
        unselectedItemColor: Colors.black,
        elevation: 10,
        iconSize: 24,

        // showUnselectedLabels: false,
        selectedFontSize: 16,
        onTap: (value) {
          selectedIndex = value;

          setState(() {});
        },
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        // child: Column(
        //   children: [
        //     Row(
        //       children: [
        //         Expanded(child: Divider(color: Colors.yellow)),
        //         SizedBox(width: 15),
        //         Text("Or continue with"),
        //         SizedBox(width: 15),
        //         Expanded(child: Divider(color: Colors.yellow)),
        //       ],
        //     ),
        //     Row(
        //       children: [
        //         Expanded(
        //           flex: 1,
        //           child: TextWithIcon(
        //             onPressed: () {},
        //             textColour: Colors.blueAccent,
        //             text: "Google",
        //             icon: Icons.facebook,
        //             iconColour: Colors.blue,
        //             backgroundColor: Colors.white,
        //           ),
        //         ),
        //         SizedBox(width: 10),
        //         Expanded(
        //           flex: 1,
        //           child: TextWithIcon(
        //             onPressed: () {},
        //             textColour: Colors.blueAccent,
        //             text: "Facebook",
        //             icon: Icons.facebook,
        //             iconColour: Colors.blue,
        //             backgroundColor: Colors.white,
        //           ),
        //         ),
        //       ],
        //     ),
        //   ],
        // ),
      ),
    );
  }
}
