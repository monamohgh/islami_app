import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/home/tabs/hadeth/hadeth_tab.dart';
import 'package:islami_app/home/tabs/quran/quran_tab.dart';
import 'package:islami_app/home/tabs/radio/radio_tab.dart';
import 'package:islami_app/home/tabs/sebha/sebha_tab.dart';
import 'package:islami_app/home/tabs/time/time_tab.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

import '../utils/size_config.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabList = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  List<String> backgroundImages = [
    AppAssets.quranBg,
    AppAssets.hadethBg,
    AppAssets.sebhaBg,
    AppAssets.radioBg,
    AppAssets.timeBg,
  ];

  ///  Map=>third way to handle the BackgroundImage of the tabs
// Map<int,String>imagesList={
//   0:AppAssets.quranBg,
//   1:AppAssets.hadethBg,
//   2:AppAssets.sebhaBg,
//   3:AppAssets.radioBg,
//   4:AppAssets.timeBg,
// };
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image(
          image: AssetImage(
            // getBackgroundImage()// the usage of second way to handle the BackgroundImage of the tabs
              backgroundImages[selectedIndex]
            // imagesList[selectedIndex]!,
          ),
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          backgroundColor: AppColors.transparentColor,
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(canvasColor: AppColors.primary),
            child: BottomNavigationBar(
              selectedLabelStyle: AppStyles.bold12White,
              currentIndex: selectedIndex,
              onTap: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },

              ///BottomNavigationBar could be either fixed or moving (shifting).
              /// It is fixed if there are 3 items and changes to shifting for 4 or more items.
              /// We can override this behavior by setting BottomNavigationBar.type parameter.
              /// if we want to use backgroundColor we can make it fixed
              /// or wrap BottomNavigationBar with Theme and change canvas color
              ///data: Theme.of(context).copyWith(canvasColor: AppColors.primary),
              ///we take copy from the theme of the app(dark or light) to change the color only in BottomNavigationBar and not affect in the hole app
              // type: BottomNavigationBarType.fixed,
              // backgroundColor: AppColors.primary,// to set backgroundColor for 3 items or less
              items: [
                buildNavItem(
                  icon: AppAssets.quranIcon,
                  label: 'Quran',
                  index: 0,
                ),
                buildNavItem(
                  icon: AppAssets.hadethIcon,
                  label: 'Hadeth',
                  index: 1,
                ),
                buildNavItem(
                  icon: AppAssets.sebhaIcon,
                  label: 'Sebha',
                  index: 2,
                ),
                buildNavItem(
                  icon: AppAssets.radioIcon,
                  label: 'Radio',
                  index: 3,
                ),
                buildNavItem(icon: AppAssets.timeIcon, label: 'Time', index: 4),
              ],
            ),
          ),
          body: SafeArea(
            child: Column(
              spacing: SizeConfig.getHeight(context) * .01,
              children: [
                Image(image: AssetImage(AppAssets.appBar)),
                Expanded(
                  child: tabList[selectedIndex],
                ),

              ],
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigationBarItem buildNavItem({
    required String icon,
    required String label,
    required int index,
  }) {
    bool isSelected = selectedIndex == index;
    return BottomNavigationBarItem(
      icon: Container(
        padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.getWidth(context) * 0.04,
            vertical: SizeConfig.getHeight(context) * 0.006),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(66),
          color: isSelected ? AppColors.blackBg : AppColors.transparentColor,
        ),
        child: SvgPicture.asset(
          icon,
          colorFilter: ColorFilter.mode(
            isSelected ? AppColors.white : AppColors.black,
            BlendMode.srcIn,
          ),
        ),
      ),
      label: label,
    );
  }

/// second way to handle the BackgroundImage of the tabs
//   String getBackgroundImage() {
//     switch (selectedIndex) {
//       case 0:
//         return AppAssets.quranBg;
//       case 1:
//         return AppAssets.hadethBg;
//       case 2:
//         return AppAssets.sebhaBg;
//       case 3:
//         return AppAssets.radioBg;
//       case 4:
//         return AppAssets.timeBg;
//         default:
//           return AppAssets.quranBg;
//     }
//   }
}
