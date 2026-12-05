import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeSlider extends StatefulWidget {
  const HomeSlider({super.key});

  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    List<String> images = [
      "https://img-cdn.misfitsmarket.com/melodious-taiyaki-9pkr2z/aOZkY55xUNkB1vhz_Assortment_Pile_Mobile-1-.jpg",
      "https://food.ubc.ca/wp-content/uploads/2020/02/Save-Money-On-Groceries_UBC-Food-Services.jpg",
      "https://static.vecteezy.com/system/resources/thumbnails/072/265/212/small/wire-shopping-basket-filled-with-groceries-on-green-background-photo.jpeg",
      "https://t3.ftcdn.net/jpg/05/61/74/38/360_F_561743805_lYjKg65WKPSG7bnc0CmT8lqmdrVLwf6x.jpg",
    ];

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 150.0,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3),
            onPageChanged: (index, reason) {
              setState(() {
                activeIndex = index;
              });
            },
          ),

          items:
              images.map((i) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: NetworkImage(i),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              }).toList(),
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: AnimatedSmoothIndicator(
            activeIndex: activeIndex,
            count: images.length,
            effect: ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Color(0xff53B175),
              dotColor: Color(0xffD9D9D9),
            ),
          ),
        ),
      ],
    );
  }
}
