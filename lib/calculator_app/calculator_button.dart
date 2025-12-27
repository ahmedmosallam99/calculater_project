import 'package:calculater_project/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
typedef OnClick = void Function(String);

class CalculatorButton extends StatelessWidget {
  const CalculatorButton({super.key,required this.title, this.flex =1,this.bgColor =AppColors.gray ,this.iconColor=AppColors.blue,required this.onClick});
  final String title;
  final int flex;
  final Color bgColor;
  final Color iconColor;
  final OnClick onClick;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8,vertical: 6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: () {onClick(title);},
          child: Text(title ,style: TextStyle(fontWeight: FontWeight.bold ,fontSize: 26,color: iconColor)),
        ),
      ),
    );
  }
}
