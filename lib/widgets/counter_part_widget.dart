import 'package:flutter/material.dart';

class CounterPartWidget extends StatelessWidget {
  final int count;
  const CounterPartWidget({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(14.33),
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffF0F0F0)),
            borderRadius: BorderRadius.circular(17),
          ),
          child: Icon(Icons.remove ,color: Color(0xffB3B3B3)),
        ),

        SizedBox(width: 18,),

        Text("$count",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600
        ),
        ),

        SizedBox(width: 18,),

        Container(
          padding: EdgeInsets.all(14.33),
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffF0F0F0)),
            borderRadius: BorderRadius.circular(17),
          ),
          child: Icon(Icons.add ,color: Color(0xff53B175)),
        ),

      ],
    );
  }
}