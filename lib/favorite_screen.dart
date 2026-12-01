import 'package:flutter/material.dart';
import 'package:grocery_app/model/favorite_product_model.dart';
import 'package:grocery_app/widgets/button_widget.dart';
import 'package:grocery_app/widgets/favorite_item_widget.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Center(
            child: Text("Favorurite",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400
            ),
            ),
          ),

          SizedBox(height: 15,),

          Divider(),

          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => FavoriteItemWidget(favoriteProductModel: favItems[index]),
              separatorBuilder: (context, index) =>  Divider(
              indent: 40,
              endIndent: 40,
              ),
              itemCount: favItems.length
              ),
          ) ,

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: ButtonWidget(color: Color(0xff53B175), text: "Add All To Cart", textColor: Colors.white),
          ),

          SizedBox(height: 25,)

         

        ],
      ),
    );
  }
}