import 'package:flutter/material.dart';
import 'package:plant_app_flutter_ui/constants.dart';
import 'package:plant_app_flutter_ui/screens/details/components/title_and_price.dart';
import 'image_and_icon.dart';

class BodyDetail extends StatelessWidget {
  const BodyDetail({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          ImageAndIcon(size: size),
          TitleAndPrice(title: 'Angelia', country: 'Russia', price: 440),
          SizedBox(height: kDefaultPadding),
          Row(
            children: [
              SizedBox(
                width: size.width / 2,
                height: 84,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(25),
                      ),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Buy Now',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)
                    ),
                    side: BorderSide(color: Colors.white),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Description',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}
