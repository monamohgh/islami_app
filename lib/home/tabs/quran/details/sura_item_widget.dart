import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

import '../../../../utils/size_config.dart';

class SuraItemWidget extends StatelessWidget {
  final String content;
  final int index;

  const SuraItemWidget({super.key, required this.content, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: SizeConfig.getHeight(context) * .02,
        ),
        child: Text(
          '[ ${index + 1} ] $content',

          style: AppStyles.bold20Primary,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
