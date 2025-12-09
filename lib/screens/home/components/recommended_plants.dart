import 'package:flutter/material.dart';
import 'package:plant_app_flutter_ui/screens/details/components/detail_screen.dart';

import '../../../constants.dart';

class RecommendedPlantImage extends StatelessWidget {
  const RecommendedPlantImage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          RecommendedPlantCart(
            image: 'assets/images/image_1.png',
            title: 'Samantha',
            country: 'Russia',

            price: 400,
          ),
          RecommendedPlantCart(
            image: 'assets/images/image_2.png',
            title: 'Angelica',
            country: 'Russia',

            price: 400,
          ),
          RecommendedPlantCart(
            image: 'assets/images/image_3.png',
            title: 'Samantha',
            country: 'Russia',
            price: 400,
          ),
        ],
      ),
    );
  }
}

class RecommendedPlantCart extends StatelessWidget {
  const RecommendedPlantCart({
    super.key,
    required this.price,
    required this.country,
    required this.title,
    required this.image,
  });

  final String title, image, country;
  final int price;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: (){
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => DetailScreen()));
      },
      child: Container(
        margin: EdgeInsets.only(
          left: kDefaultPadding,
          top: kDefaultPadding / 2,
          bottom: kDefaultPadding * 2.5,
        ),
        width: size.width * 0.4,
        child: Column(
          children: [
            Image.asset(image, fit: BoxFit.cover, width: double.infinity),
            GestureDetector(
              onTap: () {

              },
              child: Container(
                padding: EdgeInsets.all(kDefaultPadding / 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 10),
                      blurRadius: 50,
                      color: kPrimaryColor.withOpacity(0.23),
                    ),
                  ],
                ),
                child: Row(
                  children: <Widget>[
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '$title\n'.toUpperCase(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          TextSpan(
                            text: '$country'.toUpperCase(),
                            style: TextStyle(
                              color: kPrimaryColor.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    Text('\$$price', style: TextStyle(color: kPrimaryColor)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
