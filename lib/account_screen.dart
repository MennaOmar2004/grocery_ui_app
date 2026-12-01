import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/accoun_items_wedget.dart';
import 'package:grocery_app/widgets/button_widget.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(27),
              
                    child: Image.network(
                      "https://i.etsystatic.com/31548528/r/il/ffde13/5804742914/il_fullxfull.5804742914_ap2d.jpg",
                      fit: BoxFit.cover,
                      height: 64,
                      width: 63,
                    ),
                  ),
              
                  SizedBox(width: 20.16,),
              
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                "Afsar Hossen ",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400
                                ),
                              ),
                            ),
                                  
                            SizedBox(width: 10.15,),
                            
                                  
                            Icon(Icons.edit, color: Color(0xff53B175)),
                          ],
                        ),
                                  
                        Text(
                          "Imshuvo97@gmail.com",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff7C7C7C)
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30,),

            Divider(),

            AccounItemsWedget(text: "Orders ", icon: Icons.shopping_bag_outlined),

            Divider(),

            AccounItemsWedget(text: "My Details ", icon: Icons.person_outline),

            Divider(),

            AccounItemsWedget(text: "Delivery Address", icon: Icons.location_on_outlined),

            Divider(),

            AccounItemsWedget(text: "Payment Methods", icon: Icons.payment_outlined),

            Divider(),

            AccounItemsWedget(text: "Notifecations", icon: Icons.notifications_none_outlined),

            Divider(),
            
            Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: ButtonWidget(color: Color(0xffF2F3F2), text: "Log Out",textColor: Color(0xff53B175),),
            ),
            SizedBox(height: 25,)

          ],
        ),
      );
  }
}
