import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/size_config.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter=0;
  double turns=0;
  List<String>azkar=['سبحان الله', 'الحمد لله', 'الله أكبر'];
  int _azkarIndex = 0;
  void onSebhaTap(){
    setState(() {
      counter++;
      //تدوير السبحة بمقدار جزء من الدورة عند كل ضغطة (مثلاً 1 من 33)
      turns+=1/33;
      //تغيير الذكر كل 33 ضغطة
      if(counter==33){
        counter=0;
        _azkarIndex=(_azkarIndex+1)%azkar.length;
        ///another ways
        //_azkarIndex++;
        // if (_azkarIndex == azkar.length) {
        //   _azkarIndex = 0; // إعادة التصفير عند الوصول للنهاية
        // }
      }

    });
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onSebhaTap,
          child: Column(
            spacing: SizeConfig.getHeight(context)*.05,
            children: [
              Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى',style: AppStyles.bold36White),
              AnimatedRotation(
                  alignment: Alignment(0.0, 0.2),
                  turns: turns, // زاوية الدوران
                  duration: const Duration(milliseconds: 250),
                  child: Image(image: AssetImage(AppAssets.sebha),height: SizeConfig.getHeight(context)*.5,width:SizeConfig.getWidth(context)*1))
            ],
          ),
        ),
        Positioned(
          bottom: 150,
           left: 100,
            child: Column(
              spacing: SizeConfig.getHeight(context)*.01,
              children: [
                Text(azkar[_azkarIndex],style: AppStyles.bold36White),
                Text('$counter',style: AppStyles.bold36White,)
              ],
            ))
      ],
    );
  }
}
