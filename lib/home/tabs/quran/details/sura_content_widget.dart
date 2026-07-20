import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_styles.dart';
import '../../../../utils/size_config.dart';

class SuraContentWidget extends StatelessWidget {
  final String content;

  const SuraContentWidget({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.getHeight(context) * .02,
      ),
      child: Text(
        content,
        style: AppStyles.bold20Primary,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
      ),
    );
  }
}
