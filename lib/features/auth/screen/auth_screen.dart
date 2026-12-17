import 'package:flutter/material.dart';
import 'package:mpt_production/shared_widgets/simple_text_button.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6B46C1), Color(0xFF4F46E5), Color(0xFF2563EB)],
          // purple , indigo , blue
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            height: 300,
            width: double.infinity,
            color: Colors.white30,
            child: Column(
              children: [
                SizedBox(height: 20),
                Row(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      height: 45,
                      width: 150,
                      child: SimpleTextButton(
                        text: "Login",
                        textColour: Colors.black,
                        backgroundColor: Colors.yellow,

                        onPressed: () {},
                      ),
                    ),
                    SizedBox(
                      height: 45,
                      width: 150,
                      child: SimpleTextButton(
                        text: "SignUp",
                        textColour: Colors.white,
                        backgroundColor: Colors.grey,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 50,),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  height: 50,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.yellow, Colors.orange],
                    ),
                  ),
                  child: SimpleTextButton(
                    text: "Create Account",
                    textColour: Colors.grey,
                    backgroundColor: Colors.transparent,
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// Widget socialMedia(){
//
// }