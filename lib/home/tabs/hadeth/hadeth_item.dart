import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/home/tabs/hadeth/hadeth_text_widget.dart';
import 'package:islami_app/model/hadeth.dart';
import 'package:islami_app/model/hadeth_details_args.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/size_config.dart';

class HadethItem extends StatefulWidget {
  final int index;

   HadethItem({super.key,required this.index});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  Hadeth? hadeth;
@override
  void initState() {///implement before build
    // TODO: implement initState
    super.initState();
      loadHadethFile();
  }
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        //todo:navigate to hadeth details
        Navigator.pushNamed(context, AppRoutes.hadethDetailsScreen,arguments: HadethDetailsArgs(hadeth: Hadeth(title: hadeth?.title??'', content: hadeth?.content??''),index:widget.index));
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(image: AssetImage(AppAssets.hadethBgSlider)),
          color: AppColors.primary,
        ),
        margin: EdgeInsets.only(bottom: SizeConfig.getHeight(context)*.02),
        child:hadeth==null?
            Center(
              child: CircularProgressIndicator(
                color: AppColors.blackBg,
              ),
            )
       : Padding(
         padding:  EdgeInsets.symmetric(horizontal: SizeConfig.getHeight(context)*.02,vertical: SizeConfig.getWidth(context)*.02),
         child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image(image:AssetImage(AppAssets.hadethLeftCorner,),width: SizeConfig.getWidth(context)*.16,),
                  HadethTextWidget(text: hadeth?.title??'', textStyle: AppStyles.bold24Black),
                  Image(image:AssetImage(AppAssets.hadethRightCorner,),width: SizeConfig.getWidth(context)*.16,),
                ],
              ),
              Expanded(child: HadethTextWidget(text:hadeth?.content??'', textStyle: AppStyles.bold16Black)),
              Image(image: AssetImage(AppAssets.hadethBottomMosque))
            ],
          ),
       ),
      ),
    );
  }
  void loadHadethFile()async{
    String hadethContent=await rootBundle.loadString('assets/files/hadeth/h${widget.index}.txt');
    // List<String>hadethLines=hadethContent.split('\n');
    // String title=hadethLines[0];
    // String content='';
    // for(int i=1;i<hadethLines.length;i++){///start the content  from 1 because 0 is the title
    //   content=hadethLines[i];
    // }
    /// I want the title after index 0(title) and until the new line('\n')
    int hadethFileIndex=hadethContent.indexOf('\n');
    String title=hadethContent.substring(0,hadethFileIndex);
    /// I want the content after the new line \n +1 without giving  the end
    String content=hadethContent.substring(hadethFileIndex+1);
    /// after I have the title and the content I put it in the object from the model Hadeth
    hadeth=Hadeth(title: title, content: content);
    Future.delayed(Duration(seconds: 1),() => setState(() {
    }),);

  }
}
