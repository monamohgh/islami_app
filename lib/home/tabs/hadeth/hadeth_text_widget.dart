import 'package:flutter/material.dart';

class HadethTextWidget extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  const HadethTextWidget({super.key,required this.text,required this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Text(text,style: textStyle,textAlign: TextAlign.center,));
  }
}
