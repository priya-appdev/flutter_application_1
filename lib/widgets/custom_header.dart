import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget{

  @override
  Widget build(BuildContext context) {

    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      height: screenHeight * 0.40,
      color: Colors.black,
    );
  }
}