import 'package:flutter/material.dart';

class CommonHeader extends StatelessWidget{

  const CommonHeader({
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