import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/size_config.dart';

class SebhaTab extends StatelessWidget {
  const SebhaTab({super.key});

  @override
  Widget build(BuildContext context) {
    int counter=0;
    String zeker='';
    return Column(
      spacing: SizeConfig.getHeight(context)*.05,
      children: [
        Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى',style: AppStyles.bold36White),
        Image(image: AssetImage(AppAssets.sebha))
      ],
    );
  }
}
