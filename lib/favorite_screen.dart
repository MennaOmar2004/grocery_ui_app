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
            child: Text("Favorite",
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
            child: ButtonWidget(color: Color(0xff53B175), text: "Add All To Cart", textColor: Colors.white,
            ontap: () {
              showDialog(context: context, builder: (context) {
                return Dialog(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: DilogeBody(),
                );
              },);
            },),
          ),

          SizedBox(height: 25,)

         

        ],
      ),
    );
  }
}


class DilogeBody extends StatelessWidget {
  const DilogeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.76 ,vertical: 25.0),
      child: Column(
         mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.close),
            ),
          ),
      
          SizedBox(height: 19,),
      
          Image.asset("assets/groceries.png",width: 180,height: 180,),
      
          SizedBox(height: 50,),
      
          Text("Oops! Order Failed",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600
          ),
          ),
          
      
          SizedBox(height: 20.71,),
      
          Text("Something went tembly wrong.",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xff7C7C7C)
          ),
          ),
      
          SizedBox(height: 60.51,),
      
          ButtonWidget(color: Color(0xff53B175), text: "Please Try Again", textColor: Colors.white),
          TextButton(
            onPressed: () {},
             child: Text("Back To Home",style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black
          ),))
        ],
      ),
    );
  }
}