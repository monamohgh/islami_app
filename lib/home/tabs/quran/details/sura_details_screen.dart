import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/home/tabs/quran/details/sura_details_screen1.dart';
import 'package:islami_app/home/tabs/quran/details/sura_item_widget.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

import '../../../../utils/size_config.dart';

class SuraDetailsScreen extends StatefulWidget {
  SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];
  bool showFirstView = true;
  late MostRecentProvider mostRecentProvider;

  @override
  Widget build(BuildContext context) {
    ///create object from provider
    mostRecentProvider=Provider.of<MostRecentProvider>(context);
    /// to receive the data from the navigation with arguments
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (verses.isEmpty) {
      loadSuraFile(index); //show only once
    }

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.primary),
        backgroundColor: AppColors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              QuranResources.englishQuranSuraList[index],
              style: AppStyles.bold20Primary,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                elevation: 0,
              ),
              onPressed: () {
                setState(() {
                  showFirstView = !showFirstView;
                });
              },
              child: Image(image: AssetImage(AppAssets.switchButton)),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: showFirstView
          ? Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.getWidth(context) * .04,
              ),
              child: Column(
                spacing: SizeConfig.getHeight(context) * .02,
                children: [
                  Row(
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
                  Expanded(
                    child: verses.isEmpty
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          )
                        : ListView.separated(
                            itemBuilder: (context, index) {
                              return SuraItemWidget(
                                content: verses[index],
                                index: index,
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(
                                height: SizeConfig.getHeight(context) * 0.02,
                              );
                            },
                            itemCount: verses.length,
                          ),
                  ),
                  Image(image: AssetImage(AppAssets.imageMosqueBottom)),
                ],
              ),
            )
          : SuraDetailsScreen1(),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    mostRecentProvider.getMostRecentList();
  }

  void loadSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/quran/${index + 1}.txt',
    );
    List<String> lines = fileContent.split('\n');
    for (int i = 0; i < lines.length; i++) {
      print(lines[i]);
    }
    verses = lines;
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
