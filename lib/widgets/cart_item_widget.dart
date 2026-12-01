import 'package:flutter/material.dart';
import 'package:grocery_app/model/cart_product_model.dart';
import 'package:grocery_app/widgets/counter_part_widget.dart';

class CartItemWidget extends StatelessWidget {
  final CartProductModel cartProductModel;
  const CartItemWidget({super.key, required this.cartProductModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
      child: Row(
        children: [
          Image.asset(cartProductModel.image),

          SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartProductModel.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                ),
            
                SizedBox(height: 5),
            
                Text(
                  cartProductModel.supTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff7C7C7C),
                  ),
                ),
            
                SizedBox(height: 14),
            
                CounterPartWidget(count: cartProductModel.count,),
              ],
            ),
          ),

          Column(
            children: [
              Icon(Icons.close ,color: Color(0xffB3B3B3)),
              
              SizedBox(height: 50),

              Text(
                "\$${cartProductModel.price}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
