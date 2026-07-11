import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      body: Column(
        spacing: 15,
        children: [
          Image(image: AssetImage('assets/images/appbar.png')),
          Expanded(
            child: IntroductionScreen(
              globalBackgroundColor: Color(0xff202020),
              baseBtnStyle: TextButton.styleFrom(
                foregroundColor: const Color(
                  0xffE2BE7F,
                ), // لون النص الافتراضي للأزرار
                // splashFactory: NoSplash.splashFactory,//إلغاء تأثير الـ Splash البنفسجي تماماً
              ),
              pages: [
                PageViewModel(
                  title: '',
                  body: "Welcome To Islami App",
                  image: Center(
                    child: Image.asset(
                      "assets/images/welcome.png",
                      height: 250.0,
                    ),
                  ),
                  decoration: const PageDecoration(
                    bodyTextStyle: TextStyle(
                      fontSize: 24.0,
                      color: Color(0xffE2BE7F),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                PageViewModel(
                  title: "Welcome To Islami",
                  body: "We Are Very Excited To Have You In Our Community",
                  image: Center(
                    child: Image.asset(
                      "assets/images/mosque.png",
                      height: 250.0,
                    ),
                  ),
                  decoration: const PageDecoration(
                    titleTextStyle: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffE2BE7F),
                    ),
                    bodyTextStyle: TextStyle(
                      fontSize: 20.0,
                      color: Color(0xffE2BE7F),
                    ),
                  ),
                ),
                PageViewModel(
                  title: "Reading the Quran",
                  body: "Read, and your Lord is the Most Generous",
                  image: Center(
                    child: Image.asset(
                      "assets/images/quran.png",
                      height: 250.0,
                    ),
                  ),
                  decoration: const PageDecoration(
                    titleTextStyle: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffE2BE7F),
                    ),
                    bodyTextStyle: TextStyle(
                      fontSize: 20.0,
                      color: Color(0xffE2BE7F),
                    ),
                  ),
                ),
                PageViewModel(
                  title: "Bearish",
                  body: "Praise the name of your Lord, the Most High",
                  image: Center(
                    child: Image.asset(
                      "assets/images/hands.png",
                      height: 250.0,
                    ),
                  ),
                  decoration: const PageDecoration(
                    titleTextStyle: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffE2BE7F),
                    ),
                    bodyTextStyle: TextStyle(
                      fontSize: 20.0,
                      color: Color(0xffE2BE7F),
                    ),
                  ),
                ),
                PageViewModel(
                  title: "Holy Quran Radio",
                  body:
                      "You can listen to the Holy Quran Radio through the application for free and easily",
                  image: Center(
                    child: Image.asset("assets/images/mic.png", height: 250.0),
                  ),
                  decoration: const PageDecoration(
                    titleTextStyle: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffE2BE7F),
                    ),
                    bodyTextStyle: TextStyle(
                      fontSize: 20.0,
                      color: Color(0xffE2BE7F),
                    ),
                  ),
                ),
              ],

              // 2. Configure navigation action behaviors
              onDone: () {
                // Navigate to your app's home screen when user completes onboarding
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },

              // 3. Define control buttons and settings
              showBackButton: true,

              // showSkipButton: true,
              // skip: const Text("skip", style: TextStyle(fontWeight: FontWeight.w600,color: Color(0xffE2BE7F)),),
              next: const Text(
                "Next",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xffE2BE7F),
                ),
              ),
              back: const Text(
                "Back",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xffE2BE7F),
                ),
              ),
              done: const Text(
                "Finish",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xffE2BE7F),
                ),
              ),

              // 4. Style page progression dots indicator
              dotsDecorator: DotsDecorator(
                size: const Size.square(10.0),
                activeSize: const Size(20.0, 10.0),
                activeColor: Color(0xffE2BE7F),
                color: Color(0xff707070),
                spacing: const EdgeInsets.symmetric(horizontal: 3.0),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
