import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/home/tabs/quran/sura_widget.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/size_config.dart';

import '../../../utils/app_colors.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    // var size=MediaQuery.of(context).size;
    // var width= MediaQuery.of(context).size.width;
    // var height= MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.getWidth(context) * 0.04
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SizeConfig.getHeight(context) * .01,
        children: [
          TextField(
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
                      AppColors.primary, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          Text('Most Recently', style: AppStyles.bold16White,),
          SizedBox(
            height: SizeConfig.getHeight(context) * 0.16,
            child: ListView.separated(scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: SizeConfig
                              .getWidth(context) * 0.04),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text('Al-Anbiya', style: AppStyles.bold24Black,),
                              Text('الأنبياء', style: AppStyles.bold24Black),
                              Text('112 Verses', style: AppStyles.bold14Black,),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: SizeConfig
                              .getHeight(context) * 0.007),
                          child: Image(image: AssetImage(
                              AppAssets.imageMostRecently)),
                        )
                      ],
                    ),
                  );
                }, separatorBuilder: (context, index) {
                  return SizedBox(width: SizeConfig.getWidth(context) * 0.04);
                }, itemCount: 10),
          ),
          Text('Suras List', style: AppStyles.bold16White,),
          Expanded(child: ListView.separated(
              itemBuilder: (context, index) {
                return InkWell(
                    onTap: () {
                      //todo:navigate to sura details screen
                      //navigation with arguments
                      Navigator.pushNamed(
                          context, AppRoutes.suraDetailsRouteName,
                          arguments: index);
                    },
                    child: SuraWidget(index: index,)
                );
              },
              separatorBuilder: (context, index) {
                return Divider(
                  endIndent: SizeConfig.getWidth(context) * 0.10,
                  indent: SizeConfig.getWidth(context) * 0.10,
                );
              },
              itemCount: QuranResources.ayaNumberList.length))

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
}
