import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';

import '../utils/app_styles.dart';
import '../utils/size_config.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        spacing: SizeConfig.getHeight(context) * 0.06,
        children: [
          Image(image: AssetImage(AppAssets.appBar)),
          Expanded(
            child: IntroductionScreen(
              globalBackgroundColor: AppColors.black,
              baseBtnStyle: TextButton.styleFrom(
                  foregroundColor: AppColors
                      .primary // لون النص الافتراضي للأزرار
                // splashFactory: NoSplash.splashFactory,//إلغاء تأثير الـ Splash البنفسجي تماماً
              ),
              pages: [
                PageViewModel(
                  title: '',
                  body: "Welcome To Islami App",
                  image: Center(
                    child: Image.asset(AppAssets.welcome, height: 250.0),
                  ),
                  decoration: PageDecoration(
                    bodyTextStyle: AppStyles.bold24Primary,
                  ),
                ),
                PageViewModel(
                  title: "Welcome To Islami",
                  body: "We Are Very Excited To Have You In Our Community",
                  image: Center(
                    child: Image.asset(AppAssets.mosque, height: 250.0),
                  ),
                  decoration: PageDecoration(
                    titleTextStyle: AppStyles.bold24Primary,
                    bodyTextStyle: AppStyles.bold20Primary,
                  ),
                ),
                PageViewModel(
                  title: "Reading the Quran",
                  body: "Read, and your Lord is the Most Generous",
                  image: Center(
                    child: Image.asset(AppAssets.quran, height: 250.0),
                  ),
                  decoration: PageDecoration(
                    titleTextStyle: AppStyles.bold24Primary,
                    bodyTextStyle: AppStyles.bold20Primary,
                  ),
                ),
                PageViewModel(
                  title: "Bearish",
                  body: "Praise the name of your Lord, the Most High",
                  image: Center(
                    child: Image.asset(AppAssets.hands, height: 250.0),
                  ),
                  decoration: PageDecoration(
                    titleTextStyle: AppStyles.bold24Primary,
                    bodyTextStyle: AppStyles.bold20Primary,
                  ),
                ),
                PageViewModel(
                  title: "Holy Quran Radio",
                  body:
                      "You can listen to the Holy Quran Radio through the application for free and easily",
                  image: Center(
                    child: Image.asset(AppAssets.mic, height: 250.0),
                  ),
                  decoration: PageDecoration(
                    titleTextStyle: AppStyles.bold24Primary,
                    bodyTextStyle: AppStyles.bold20Primary,
                  ),
                ),
              ],

              // 2. Configure navigation action behaviors
              onDone: () {
                // Navigate to your app's home screen when user completes onboarding
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                );
              },

              // 3. Define control buttons and settings
              showBackButton: true,

              // showSkipButton: true,
              // skip: const Text("skip", style: TextStyle(fontWeight: FontWeight.w600,color: Color(0xffE2BE7F)),),
              next: Text("Next", style: AppStyles.bold16Primary),
              back: Text("Back", style: AppStyles.bold16Primary),
              done: Text("Finish", style: AppStyles.bold16Primary),

              // 4. Style page progression dots indicator
              dotsDecorator: DotsDecorator(
                size: const Size.square(10.0),
                activeSize: const Size(20.0, 10.0),
                activeColor: AppColors.primary,
                color: AppColors.gray,
                spacing: EdgeInsets.symmetric(
                    horizontal: SizeConfig.getWidth(context) * 0.01
                ),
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
