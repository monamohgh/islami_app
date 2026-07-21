import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/home/tabs/hadeth/hadeth_item.dart';
import 'package:islami_app/utils/size_config.dart';

class HadethTab extends StatelessWidget {
  const HadethTab({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(height:SizeConfig.getHeight(context)*.66, enlargeCenterPage: true),
      items: List.generate(50, (index) => index + 1).map((index) {
        return HadethItem(index: index,);
       }).toList(),
    );
  }
}
