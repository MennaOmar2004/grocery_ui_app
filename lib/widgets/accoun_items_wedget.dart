import 'package:flutter/material.dart';

class AccounItemsWedget extends StatelessWidget {
  final String text;
  final IconData icon;
  
  const AccounItemsWedget({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric( horizontal: 26 , vertical: 15),
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: 20,),
          Expanded(
            child: Text(text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded)
        ],
      ),
    );
  }
}