import 'package:flutter/material.dart';
import 'package:visiting_card/Core/ConstColor/color.dart';
import 'package:visiting_card/Core/TextTheme/Texttheme.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double height;
  final double width;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final double borderRadius;
  final FontType fontType; 

   const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.height,
    required this.width,
    this.backgroundColor = Constcolor.mainButtonColor,
    this.textColor = Colors.white,
    this.fontSize = 20,
    this.fontWeight = FontWeight.w500,
    this.borderRadius = 10,
    required this.fontType,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: SupportText(
            text: text,
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: textColor,
            fontType: fontType,
          ),
        ),
      ),
    );
  }
}
