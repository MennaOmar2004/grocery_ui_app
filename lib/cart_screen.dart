import 'package:flutter/material.dart';
import 'package:grocery_app/model/cart_product_model.dart';
import 'package:grocery_app/widgets/button_widget.dart';
import 'package:grocery_app/widgets/cart_item_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Center(
            child: Text(
              "My Cart",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
          ),

          SizedBox(height: 15),

          Divider(),

          Expanded(
            child: ListView.separated(
              itemBuilder:
                  (context, index) =>
                      CartItemWidget(cartProductModel: cartItems[index]),
              separatorBuilder:
                  (context, index) => Divider(indent: 40, endIndent: 40),
              itemCount: cartItems.length,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: ButtonWidget(
              color: Color(0xff53B175),
              text: "Go to Checkout",
              textColor: Colors.white,
              ontap: () {
                showModalBottomSheet(
                  context: context,
                  builder:
                      (context) => SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 25,
                                vertical: 20,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Checkout",
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                        
                                  Icon(Icons.close),
                                ],
                              ),
                            ),
                        
                            Divider(),
                            BottomSheetItem(text: "Delivery",suptext: "Select Method",),
                        
                            Divider(indent: 30, endIndent: 30, height: 30),
                            BottomSheetItem(text: "Pament", suptext: "",),
                        
                            Divider(indent: 30, endIndent: 30, height: 30),
                            BottomSheetItem(text: "Promo Code", suptext: "Pick discount",),
                        
                            Divider(indent: 30, endIndent: 30, height: 30),
                            BottomSheetItem(text: "Total Cost", suptext: "\$13.97",),
                        
                            Divider(indent: 30, endIndent: 30, height: 30),
                        
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 25),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "By placing an order you agree to our",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff7C7C7C),
                                    ),
                                  ),
                                  Text("Terms And Conditions"),
                                ],
                              ),
                            ),
                        
                            SizedBox(height: 26.5),
                        
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 25),
                              child: ButtonWidget(
                                color: Color(0xff53B175),
                                text: "Place Order",
                                textColor: Colors.white,
                              ),
                            ),
                        
                            SizedBox(height: 30),
                          ],
                        ),
                      ),
                );
              },
            ),
          ),

          SizedBox(height: 25),
        ],
      ),
    );
  }
}

class BottomSheetItem extends StatelessWidget {
  final String text; 
  final String suptext;
  const BottomSheetItem({super.key, required this.text, required this.suptext});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xff7C7C7C),
              ),
            ),
          ),

          Text(
            suptext,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          SizedBox(width: 10),

          Icon(Icons.arrow_forward_ios_rounded),
        ],
      ),
    );
  }
}
