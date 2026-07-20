import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/home/tabs/quran/details/sura_content_widget.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import '../../../../utils/size_config.dart';

class SuraDetailsScreen1 extends StatefulWidget {
  SuraDetailsScreen1({super.key});

  @override
  State<SuraDetailsScreen1> createState() => _SuraDetailsScreen1State();
}

class _SuraDetailsScreen1State extends State<SuraDetailsScreen1> {
  String verses = '';

  @override
  Widget build(BuildContext context) {
    /// to receive the data from the navigation with arguments
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (verses.isEmpty) {
      loadSuraFile(index); //call only once
    }

    return Scaffold(
      backgroundColor: AppColors.black,
      ///I delete the appBar here because it exist in firstDetailsScreen before switching
      // appBar: AppBar(
      //   iconTheme: IconThemeData(color: AppColors.primary),
      //   backgroundColor: AppColors.black,
      //   // title: Text(
      //   //   QuranResources.englishQuranSuraList[index],
      //   //   style: AppStyles.bold20Primary,
      //   // ),
      //   centerTitle: true,
      // ),
      body: Column(
        spacing: SizeConfig.getHeight(context) * .02,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.getWidth(context) * .04,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image(image: AssetImage(AppAssets.imageLeftCorner)),
                Text(
                  QuranResources.arabicQuranSuraList[index],
                  style: AppStyles.bold24Primary,
                ),
                Image(image: AssetImage(AppAssets.imageRightCorner)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.getWidth(context) * .04,
              ),
              child: verses.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    )
                  : SingleChildScrollView(child: SuraContentWidget(content: verses)),
            ),
          ),
          Image(image: AssetImage(AppAssets.imageMosqueBottom)),
        ],
      ),
    );
  }

  void loadSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/quran/${index + 1}.txt',
    );
    List<String> lines = fileContent.split('\n');
    for (int i = 0; i < lines.length; i++) {
      lines[i] += '[ ${i + 1} ]'; //number of verse
    }
    verses = lines.join(' ');
    setState(() {});
  }
}
