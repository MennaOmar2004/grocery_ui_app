import 'package:flutter/material.dart';
import 'package:grocery_app/model/favorite_product_model.dart';

class FavoriteItemWidget extends StatelessWidget {
  final FavoriteProductModel favoriteProductModel;
  const FavoriteItemWidget({super.key, required this.favoriteProductModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
      child: Row(
        children: [
          Image.asset(favoriteProductModel.image),

          SizedBox(width: 42),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  favoriteProductModel.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
            
                SizedBox(height: 5),
            
                Text(
                  favoriteProductModel.supTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff7C7C7C),
                  ),
                ),
            
                
              ],
            ),
          ),

          Row(
            children: [
              Text(
                "\$${favoriteProductModel.price}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              SizedBox(width: 10),

              Icon(Icons.arrow_forward_ios_rounded)
            ],
          ),
        ],
      ),
    );
  }
}