import 'package:flutter/material.dart';

class CustomeItem extends StatelessWidget{

  final String title;

  const CustomeItem({
    super.key,
    required this.title
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.amber, width: 1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(title, style: const TextStyle(color: Colors.black)),
    );
  }
}