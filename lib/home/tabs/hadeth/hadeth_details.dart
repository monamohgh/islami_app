import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/home/tabs/quran/details/sura_content_widget.dart';
import 'package:islami_app/model/hadeth_details_args.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import '../../../../utils/size_config.dart';
import 'hadeth_text_widget.dart';

class HadethDetails extends StatefulWidget {
  HadethDetails({super.key});

  @override
  State<HadethDetails> createState() => _HadethDetailsState();
}

class _HadethDetailsState extends State<HadethDetails> {

  @override
  Widget build(BuildContext context) {
    /// to receive the data from the navigation with arguments
   var args = ModalRoute.of(context)?.settings.arguments as HadethDetailsArgs;
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        iconTheme:  IconThemeData(color: AppColors.primary),
        backgroundColor: AppColors.black,
        centerTitle: true,
        title: Text('Hadeth ${args.index}',
        style: AppStyles.bold20Primary,
        ),
      ),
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
                HadethTextWidget(text: args.hadeth?.title??'', textStyle: AppStyles.bold24Primary),
                Image(image: AssetImage(AppAssets.imageRightCorner)),
              ],
            ),
          ),
          Expanded(child: Padding(padding:
          EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(context)*.04),
            child: SingleChildScrollView(
              child: HadethTextWidget(text: args.hadeth?.content??'', textStyle: AppStyles.bold20Primary),
            ),
          )),
          Image(image: AssetImage(AppAssets.imageMosqueBottom)),
        ],
      ),
    );
  }
}
