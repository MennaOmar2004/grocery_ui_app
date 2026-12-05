import 'package:flutter/material.dart';
import 'package:grocery_app/model/cart_product_model.dart';
import 'package:grocery_app/widgets/grocery_container_widget.dart';
import 'package:grocery_app/widgets/home_slider.dart';
import 'package:grocery_app/widgets/item_container_widget.dart';
import 'package:grocery_app/widgets/section_name_widget.dart';
import 'package:grocery_app/widgets/text_field_widget.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.71),
            child: Column(
              children: [
                Image.asset("assets/group.png", width: 20.88, height: 23.78),
          
                SizedBox(height: 8),
          
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, color: Color(0xff4C4F4D)),
                    Text(
                      " Dhaka, Banassre",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4C4F4D),
                      ),
                    ),
                  ],
                ),
          
                SizedBox(height: 20),
          
                TextFieldWidget(),
          
                SizedBox(height: 30),
                
                HomeSlider(),
                
                SizedBox(height: 30),
          
                SectionName(title: "Exclusive Offer",),
          
                SizedBox(height: 20),
          
                SizedBox(
                  height: 260,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return ItemContainer(cartProductModel: cartItems[index],);
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 15,),
                    itemCount: cartItems.length,
                  ),
                ),
          
                SizedBox(height: 30),
          
                SectionName(title: "Best Selling",),
          
                SizedBox(height: 20),
          
                SizedBox(
                  height: 260,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return ItemContainer(cartProductModel: cartItems[index],);
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 15,),
                    itemCount: cartItems.length,
                  ),
                ),

                SizedBox(height: 30),
          
                SectionName(title: "Groceries",),
          
                SizedBox(height: 20),

                SizedBox(
                  height: 100,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return  GroceryContainer();
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 15,),
                    itemCount: cartItems.length,
                  ),
                ),

                SizedBox(height: 20),
          
                SizedBox(
                  height: 260,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return ItemContainer(cartProductModel: cartItems[index],);
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 15,),
                    itemCount: cartItems.length,
                  ),
                ),

               
              ],
            ),
          ),
        ),
      );
  }
}




