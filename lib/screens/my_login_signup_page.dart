import 'package:flutter/material.dart';
import 'package:mpt_production/constants/app_colors.dart';
import 'package:mpt_production/screens/home_screen.dart';

class MyLoginSignupPage extends StatefulWidget {
  const MyLoginSignupPage({super.key});

  @override
  State<MyLoginSignupPage> createState() => _MyLoginSignupPageState();
}

class _MyLoginSignupPageState extends State<MyLoginSignupPage> {
  bool isLogin = true;
  bool showPassword = false;

  TextEditingController nameTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SingleChildScrollView(
        child: Container(
          height: 1000,
          width: double.infinity, 
        
        
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.purple_gradient, AppColors.indigo_gradient, AppColors.blue_gradient],
              // purple , indigo , blue
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 50),
        
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: logoHeader(),
                ),
        
        
                Container(
                  child: isLogin ? dynamicMessageLogin() : dynamicMessageSignUp(),
                ),
        
        
        
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white30,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: commonTabButton(
                                  tabButtonName: "Login",
                                  tabButtonBackgroundColor: isLogin
                                      ? AppColors.yellow
                                      : AppColors.white30,
                                  tabButtonForegroundColor: isLogin ? AppColors.black : AppColors.white,
                                  fontWeightOnSelect: isLogin ? FontWeight.bold : FontWeight.normal,
                                  onTapOnTabButton: () {
                                    if (isLogin == false) {
                                      isLogin = true;
                                      setState(() {});
                                    }
                                  },
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: commonTabButton(
                                  tabButtonName: "Sign Up",
                                  tabButtonBackgroundColor: !isLogin
                                      ? AppColors.yellow
                                      : AppColors.white30,
                                  tabButtonForegroundColor: !isLogin ? AppColors.black : AppColors.white,
                                  fontWeightOnSelect: !isLogin ? FontWeight.bold : FontWeight.normal,
                                  onTapOnTabButton: () {
                                    if (isLogin == true) {
                                      isLogin = false;
                                      setState(() {});
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
        
                          commonSpacingSizedBox(),
        
                          !isLogin
                              ? Column(
                                children: [
                                  comboTextFieldCombo(
                                      relatedController: nameTextEditingController,
                                      fieldTitle: "Name",
                                      prefixTFIcon: Icons.person,
                                      textFieldhint: "Full Name",
                                    ),
                                  SizedBox(height: 10,)
                                ],
                              )
                              : SizedBox(),
        
                          comboTextFieldCombo(
                            relatedController: nameTextEditingController,
                            fieldTitle: "Email Address",
                            prefixTFIcon: Icons.email_outlined,
                            textFieldhint: "you@example.com",
                          ),
        
                          commonSpacingSizedBox(),
        
                          comboPasswordFieldCombo(
                            relatedController: passwordTextEditingController,
                            obscureTextcondition: !showPassword,
                            fieldTitle: "Password",
                            prefixTFIcon: Icons.lock_outline,
                            textFieldhint: '••••••••',
                            suffixTFIcon: !showPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            suffixIconOnpress: () {
                              setState(() {
                                showPassword = !showPassword;
                              });
                            },
                          ),
        
                          commonSpacingSizedBox(),
                          Container(
                            child: isLogin
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      checkBoxCombo(
                                        valueTrueFalse: true,
                                        checkboxVoidFunction: (value) {},
                                      ),
                                      resetPasswordLink(),
                                    ],
                                  )
                                : Column(
                                    children: [
                                      Text(
                                        "By continuing to Create Account, you accept our ",style: TextStyle(fontSize: 16),
                                      ),
                                      InkWell(onTap: (){},
                                        child: Text(
                                          "Terms of Use and our Privacy Policy",
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: AppColors.orange,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
        
                                    ],
                                  ),
                          ),
                          commonSpacingSizedBox(),
        
                          commonSubmitButton(
                            buttonNameSubmit: isLogin
                                ? "Login"
                                : "Create Account",
                            loginOrcreateAccount: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                              );
                            },
                          ),
        
                          commonSpacingSizedBox(),
        
                          dividerSeparation(),
        
                          commonSpacingSizedBox(),
        
                          Row(mainAxisAlignment: .center,
                            children: [
                              Expanded(
                                child: commonButtonSocialLogin(
                                  imagePath: "assets/google.png",
                                  socialMediaName: "Google",
                                  socialMediaNameFontColor: AppColors.blue,
                                  socialButtonCallBack: () {},
                                ),
                              ),
        
                              SizedBox(width: 8),
        
                              Expanded(
                                child: commonButtonSocialLogin(
                                  imagePath: "assets/facebook.png",
                                  socialMediaName: "Facebook",
                                  socialMediaNameFontColor: AppColors.blue,
                                  socialButtonCallBack: () {},
                                ),
                              ),
                            ],
                          ),
        
        
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget logoHeader() {
  return Row(
    children: [
      Flexible(child: Image.asset("assets/new_logo.png", scale: 5)),

      Text(
        "Manifest",
        style: TextStyle(
          color: AppColors.white,
          fontSize: 40,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );
}

Widget dynamicMessageSignUp() {
  return Text(
    "Begin your Manifestation journey",
    style: TextStyle(
      fontSize: 18,
      color: AppColors.yellow,
      fontWeight: FontWeight.bold,
    ),
    textAlign: .center,
  );
}

//

Widget dynamicMessageLogin() {
  return Text(
    "Welcome back! continue your journey",
    style: TextStyle(
      fontSize: 18,
      color: AppColors.yellow,
      fontWeight: FontWeight.bold,
    ),
    textAlign: .center,
  );
}

Widget commonTabButton({
  required String tabButtonName,
  required Color tabButtonBackgroundColor,
  required Color tabButtonForegroundColor,
  required VoidCallback onTapOnTabButton,
  required FontWeight fontWeightOnSelect
}) {
  return SizedBox(height: 50,
    child: ElevatedButton(
      onPressed: onTapOnTabButton,
      style: ElevatedButton.styleFrom(
        backgroundColor: tabButtonBackgroundColor,
        foregroundColor: tabButtonForegroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        tabButtonName,
        style: TextStyle(fontSize: 16, fontWeight: fontWeightOnSelect ),
      ),
    ),
  );
}

Widget comboTextFieldCombo({
  required TextEditingController relatedController,
  required String fieldTitle,
  required IconData prefixTFIcon,
  required String textFieldhint,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(fieldTitle, style: TextStyle(color: AppColors.white, fontSize: 16)),
      SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: relatedController,
          style: TextStyle(fontSize: 18),
          decoration: InputDecoration(
            hint: Text(textFieldhint),
            hintStyle: TextStyle(color: AppColors.grey),
            prefixIcon: Icon(prefixTFIcon),
          ),
        ),
      ),
    ],
  );
}

Widget comboPasswordFieldCombo({
  required TextEditingController relatedController,
  required String fieldTitle,
  required IconData prefixTFIcon,
  required String textFieldhint,
  required IconData suffixTFIcon,
  required VoidCallback suffixIconOnpress,
  required bool obscureTextcondition,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(fieldTitle, style: TextStyle(color: AppColors.white, fontSize: 16)),
      SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: relatedController,
          obscureText: obscureTextcondition,
          style: TextStyle(fontSize: 18),
          decoration: InputDecoration(
            hint: Text("•••••••••"),
            hintStyle: TextStyle(color: AppColors.grey),
            prefixIcon: Icon(prefixTFIcon),
            suffixIcon: IconButton(
              onPressed: suffixIconOnpress,
              icon: Icon(suffixTFIcon),
            ),
            // Icon(suffixTFIcon),
          ),
        ),
      ),
    ],
  );
}

// Common SignupLogin Final Button

Widget commonSubmitButton({
  required VoidCallback loginOrcreateAccount,
  required String buttonNameSubmit,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      gradient: LinearGradient(colors: [AppColors.yellow, AppColors.orange]),
    ),
    child: ElevatedButton(
      onPressed: loginOrcreateAccount,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.transparent,
        shadowColor: AppColors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        buttonNameSubmit,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Widget commonButtonSocialLogin({
  required String imagePath,
  required String socialMediaName,
  required Color socialMediaNameFontColor,
  required VoidCallback socialButtonCallBack,
}) {
  return ElevatedButton(
    onPressed: socialButtonCallBack,
    child: Row(mainAxisAlignment: .center,
      children: [
        SizedBox(height: 20, width: 20, child: Image.asset(imagePath)),

        SizedBox(width: 8),
        Text(
          socialMediaName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: socialMediaNameFontColor,
          ),
        ),
      ],
    ),
  );
}

Widget checkBoxCombo({
  required bool valueTrueFalse,
  required ValueChanged<bool?> checkboxVoidFunction,
}) {
  return Row(
    children: [
      Checkbox(value: valueTrueFalse, onChanged: checkboxVoidFunction),
      SizedBox(width: 8),
      Text("Remember me", style: TextStyle(color: AppColors.white)),
    ],
  );
}

Widget resetPasswordLink() {
  return TextButton(
    onPressed: () {},
    child: Text(
      "Reset Password",
      style: TextStyle(color: AppColors.orange, fontSize: 15),
    ),
  );
}

Widget dividerSeparation() {
  return Row(
    children: [
      Expanded(child: Container(height: 1, color: AppColors.white)),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          'Or continue with',
          style: TextStyle(color: AppColors.white, fontSize: 16),
        ),
      ),
      Expanded(child: Container(height: 1, color: AppColors.white)),
    ],
  );
}

Widget commonSpacingSizedBox () {
  return SizedBox(height: 8,);
}