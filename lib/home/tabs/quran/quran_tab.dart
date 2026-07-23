import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/home/tabs/quran/sura_widget.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/size_config.dart';

import '../../../utils/app_colors.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(144, (index) => index);
///114 sura


  @override
  Widget build(BuildContext context) {
    // var size=MediaQuery.of(context).size;
    // var width= MediaQuery.of(context).size.width;
    // var height= MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.getWidth(context) * 0.04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SizeConfig.getHeight(context) * .01,
        children: [
          TextField(
            onChanged: (text) {
              //todo:search by sura name
              searchBySuraName(text);
            },
            style: AppStyles.bold16White,
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              enabledBorder: builtTextFieldDecoration(),
              focusedBorder: builtTextFieldDecoration(),
              hintText: 'Sura Name',
              // hintStyle: Theme.of(context).textTheme.headlineLarge,
              hintStyle: AppStyles.bold12White,
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SvgPicture.asset(
                  AppAssets.quranIcon,
                  colorFilter: ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
          Text('Most Recently', style: AppStyles.bold16White),
          SizedBox(
            height: SizeConfig.getHeight(context) * 0.16,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.getWidth(context) * 0.04,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text('Al-Anbiya', style: AppStyles.bold24Black),
                            Text('الأنبياء', style: AppStyles.bold24Black),
                            Text('112 Verses', style: AppStyles.bold14Black),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.getHeight(context) * 0.007,
                        ),
                        child: Image(
                          image: AssetImage(AppAssets.imageMostRecently),
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: SizeConfig.getWidth(context) * 0.04);
              },
              itemCount: 10,
            ),
          ),
          Text('Suras List', style: AppStyles.bold16White),
          Expanded(
            child:filterList.isEmpty?Center(
              child: Text('No Sura Name Found',style: AppStyles.bold20Primary,),
            )
           : ListView.separated(
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    //todo:navigate to sura details screen
                    //navigation with arguments
                    Navigator.pushNamed(
                      context,
                      AppRoutes.suraDetailsRouteName,
                      arguments: filterList[index],
                    );
                  },
                  child: SuraWidget(index: filterList[index]),
                );
              },
              separatorBuilder: (context, index) {
                return Divider(
                  endIndent: SizeConfig.getWidth(context) * 0.10,
                  indent: SizeConfig.getWidth(context) * 0.10,
                );
              },
              itemCount:filterList.length,
            ),
          ),
        ],
      ),
    );
  }
  OutlineInputBorder builtTextFieldDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColors.primary, width: 2),
    );
  }

  void searchBySuraName(String suraName) {
    List<int>searchList=[];//search by index
    for(int i=0;i<QuranResources.englishQuranSuraList.length;i++){
      if(QuranResources.englishQuranSuraList[i].toLowerCase().contains(suraName.toLowerCase())){
        searchList.add(i);
      }
      if(QuranResources.arabicQuranSuraList[i].contains(suraName)){
        searchList.add(i);
      }
    }
  filterList=searchList;
    setState(() {

    });

  }
}
