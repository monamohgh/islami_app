import 'package:flutter/material.dart';
import 'package:islami_app/cache/shared_prefs_utils.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../../../utils/size_config.dart';

class MostRecentWidget extends StatefulWidget {
   MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => _MostRecentWidgetState();
}

class _MostRecentWidgetState extends State<MostRecentWidget> {
   late MostRecentProvider mostRecentProvider;
    @override
  void initState() {
    // TODO: implement initState
      super.initState();
      //todo:this bloc od code can be executed before build
      WidgetsBinding.instance.addPostFrameCallback( (timeStamp) {
        //todo:this bloc od code can be executed after build
        mostRecentProvider.getMostRecentList();
      },);

      // readMostRecentList();
  }
  //initState cant be async and getMostRecentList return future
   // so we create a function only to call the future function
  // void readMostRecentList()async{
  //     mostRecentList=await getMostRecentList();
  //   setState(() {
  //
  //   });
  // }
  @override
  Widget build(BuildContext context) {
    ///create object from provider
       mostRecentProvider=Provider.of<MostRecentProvider>(context);
    return Visibility(
      visible: mostRecentProvider.mostRecentList.isNotEmpty,//if the list is not empty visible=true
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SizeConfig.getWidth(context)*.01,
        children: [
          Text('Most Recently', style: AppStyles.bold16White),
          SizedBox(
            height: SizeConfig.getHeight(context) * 0.16,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (  context, index) {
                return InkWell(
                  onTap: () {
                    //todo:navigate to sura details screen
                    Navigator.pushNamed(context, AppRoutes.suraDetailsRouteName,
                    arguments: mostRecentProvider.mostRecentList[index]
                    );
                  },
                  child: Container(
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
                              Text(QuranResources.englishQuranSuraList[mostRecentProvider.mostRecentList[index]], style: AppStyles.bold24Black),
                              Text(QuranResources.arabicQuranSuraList[mostRecentProvider.mostRecentList[index]], style: AppStyles.bold24Black),
                              Text('${QuranResources.ayaNumberList[mostRecentProvider.mostRecentList[index]]} Verses', style: AppStyles.bold14Black),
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
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: SizeConfig.getWidth(context) * 0.04);
              },
              itemCount:mostRecentProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}
