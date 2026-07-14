import 'package:flutter/material.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/utils/app_assets.dart';

import '../../../utils/app_styles.dart';
import '../../../utils/size_config.dart';

class SuraWidget extends StatelessWidget {
  final int index;

  const SuraWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: SizeConfig.getWidth(context) * 0.05,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image(image: AssetImage(AppAssets.suraNumber)),
            Text('${index + 1}', style: AppStyles.bold16White),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              QuranResources.englishQuranSuraList[index],
              style: AppStyles.bold20White,
            ),
            Text(
              '${QuranResources.ayaNumberList[index]} Verses',
              style: AppStyles.bold14white,
            ),
          ],
        ),
        Spacer(),
        Text(
          QuranResources.arabicQuranSuraList[index],
          style: AppStyles.bold20White,
        ),
      ],
    );
  }
}
