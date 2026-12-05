import 'package:flutter/material.dart';
import 'package:grocery_app/bottom_nav_bar_screen.dart';
import 'package:grocery_app/widgets/button_widget.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
       decoration: BoxDecoration(
          image: DecorationImage(
            image: Image.asset("assets/onboarding.png").image,
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,

          children: [

            Image.asset("assets/white_carot.png"),

            SizedBox(height: 20,),

            Text("Welcome\nto our store",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w600,
              color: Colors.white
            ),
            textAlign: TextAlign.center,
            ),

            SizedBox(height: 10,),

            Text("Get your groceries in as fast as one hour",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Colors.white
            ),
            ),
            
            SizedBox(height: 19,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ButtonWidget(
                color: Color(0xff53B175),
                textColor: Colors.white,
                ontap: () {
                  Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) {
                    return BottomNavBarScreen();
                  },));
                },
                text: "Get Started",
              ),
            ),

            SizedBox(height: 100,),
          ],
        ), 
      ),
    );
  }
}