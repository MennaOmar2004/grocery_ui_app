import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  final Color color;
  final Color textColor;
  final String text;
  final  GestureTapCallback? ontap;
  const ButtonWidget({super.key, required this.color, required this.text, required this.textColor , this.ontap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(19),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
