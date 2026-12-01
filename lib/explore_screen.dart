import 'package:flutter/material.dart';
import 'package:grocery_app/model/cart_product_model.dart';
import 'package:grocery_app/widgets/item_container_widget.dart';
import 'package:grocery_app/widgets/text_field_widget.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Row(
              children: [
              
                Expanded(child: TextFieldWidget(icon: Icons.cancel_outlined,)),

                SizedBox(width: 20,),

                Icon(Icons.tune)
              ],
            ),

            SizedBox(height: 30,),

            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: .7,
                ),
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  return ItemContainer(
                    cartProductModel: cartItems[index],
                  );
                },
              ),
            ),
            SizedBox(height: 15,)
          ],
        ),
      ),
    );
  }
}
