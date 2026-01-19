import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  final String buttonName;
  final Color? color;
  final Function()? buttonPressed;
  const CommonButton({super.key, this.buttonPressed, required this.buttonName, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.deepOrangeAccent,
        borderRadius: BorderRadius.circular(10)
        ),
      child: TextButton(onPressed: buttonPressed, child: CommonText(data: buttonName,color: color,)));
  }
}