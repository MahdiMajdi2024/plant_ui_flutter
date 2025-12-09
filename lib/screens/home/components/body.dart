import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plant_app_flutter_ui/constants.dart';
import 'package:plant_app_flutter_ui/screens/home/components/recommended_plants.dart';
import 'package:plant_app_flutter_ui/screens/home/components/title_whit_more_button.dart';

import 'featured_plants.dart';
import 'header_whit_search_box.dart';

class BodyScreen extends StatelessWidget {
  const BodyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          HeaderWhitSearchBox(size: size),
          TitleWhitMoreButton(title: 'Recommended', press: () {}),
          RecommendedPlantImage(),
          TitleWhitMoreButton(title: 'Featured Plants', press: () {}),
          FeaturedPlants(),
          SizedBox(height: kDefaultPadding,)
        ],
      ),
    );
  }
}

