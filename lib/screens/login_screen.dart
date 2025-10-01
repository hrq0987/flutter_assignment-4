import 'package:assignement_5/components/loginscreencomponent/custom_button.dart';
import 'package:assignement_5/components/loginscreencomponent/custom_textfield.dart';
import 'package:assignement_5/components/loginscreencomponent/social_button.dart';
import 'package:assignement_5/utiles/app_colors.dart';
import 'package:assignement_5/utiles/app_teststyles.dart';
import 'package:flutter/material.dart';

import 'property_detail_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscureText = true;
  bool _rememberMe = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30,),
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back,size: 30,)
              ),
            ),
            SizedBox(height: 20,),
             Image.asset("assets/images/logo.png",width: 100, height: 100,),
            SizedBox(height: 20,),
            Text("Login to your Account", style: AppTextStyle.heading,),
            SizedBox(height: 20,),
            CustomTextField(
                hintText: "Enter your email",
                prefixIcon: Icons.email
            ),
            SizedBox(height: 20,),
            CustomTextField(
                hintText: "*************",
                prefixIcon: Icons.lock,
              obscureText: _obscureText,
              suffixIcon: IconButton(onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              }, icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility)),
            ),
            SizedBox(height: 20,),
            Row(
               mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                    value: _rememberMe,
                    onChanged:(value) {
                      setState(() {
                        _rememberMe = value ?? false;
                      });
                    },
                ),
                Text("Remember me")
              ],
            ),
             SizedBox(height: 20,),
            CustomButton(text: "Sign in", onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => PropertyDetailScreen(),));
            },),
            SizedBox(height: 20,),
            TextButton(onPressed: () {},
                child: Text("Forgot the password?" ,style: AppTextStyle.link,)
            ),
            SizedBox(height: 20,),

            Padding(
              padding:  EdgeInsets.only(left: 15, right: 15),
              child: Row(
                children: [
                  Expanded(child: Divider(thickness: 1.5,)),
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 10),
                    child: Text("or continue with"),
                  ),
                  Expanded(child: Divider(thickness: 1.5,))
                ],
              ),
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SocialButton(
                    icon: Icons.facebook,
                    color: Colors.blue,
                    onTap: () {},
                ),
                SizedBox(width: 20,),
                SocialButton(
                    icon: Icons.g_mobiledata,
                    color: Colors.red,
                    onTap: () {},
                ),
                SizedBox(width: 20,),
                SocialButton(
                  icon: Icons.apple,
                  color: Colors.black,
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Dont't have an account? "),
                GestureDetector(
                  onTap: () {},
                  child: Text("Sign up", style: AppTextStyle.link,),
                )
              ],
            )

          ]
        ),
      ),
    );
  }
}
