import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget{

  const CustomHeader({
    super.key,
    required this.child
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
  
    return Container(
      width: double.infinity,
      color: Colors.pink,
      child: child,
    );
  }
}