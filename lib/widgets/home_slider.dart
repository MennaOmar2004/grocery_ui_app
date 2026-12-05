import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';


class HomeSlider extends StatelessWidget {
  const HomeSlider({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> images = [
      "https://img-cdn.misfitsmarket.com/melodious-taiyaki-9pkr2z/aOZkY55xUNkB1vhz_Assortment_Pile_Mobile-1-.jpg",
      "https://food.ubc.ca/wp-content/uploads/2020/02/Save-Money-On-Groceries_UBC-Food-Services.jpg",
      "https://static.vecteezy.com/system/resources/thumbnails/072/265/212/small/wire-shopping-basket-filled-with-groceries-on-green-background-photo.jpeg",
      "https://t3.ftcdn.net/jpg/05/61/74/38/360_F_561743805_lYjKg65WKPSG7bnc0CmT8lqmdrVLwf6x.jpg",
    ];

    return CarouselSlider(
      options: CarouselOptions(
        height: 150.0,
        viewportFraction: 1.0,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
      ),

      items:
          images.map((i) {
            return Stack(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: NetworkImage(i),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // AnimatedSmoothIndicator(
                //   activeIndex: 1,
                //   count: 6,
                //   effect: WormEffect(),
                // ),
              ],
            );
          }).toList(),
    );
  }
}
