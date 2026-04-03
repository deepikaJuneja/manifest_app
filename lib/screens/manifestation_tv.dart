import 'package:flutter/material.dart';

class ManifestationTv extends StatelessWidget {
  const ManifestationTv({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },

                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(

                    hintText: "Search here...",
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.search, color: Colors.white),
                    suffixIcon:
                    IconButton(
                      icon: Icon(Icons.clear, color: Colors.white),
                      onPressed: () {

                      },
                    )

                ),
              ),
            ),
            SizedBox(height: 5,),
            Container(height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.yellow
            ),
            child: Center(child: Text("Video will play here")),),
            SizedBox(height: 5,),
            Expanded(
              child: ListView.builder(itemCount: 10,itemBuilder: (context, index){
                return InkWell(onTap: (){},
                  child: ListTile(
                    leading: Image.asset("assets/video_course_images/chapter_one.png"),
                    title: Text("How to practice Ho'oponopono", style: TextStyle(color: Colors.white),),
                    subtitle: Text("Guide for you to ripe the fruits",style: TextStyle(color: Colors.grey),),
                  ),
                );
              }),
            )

          ],
        ),
      ),
    );
  }
}
