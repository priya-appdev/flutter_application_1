import 'package:flutter/material.dart';

class CustomCountrylist extends StatelessWidget{

  final String countryName;
  
  const CustomCountrylist({
    super.key,
    required this.countryName
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
        horizontal: 12
      ),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: Colors.grey.shade300
          )
        ),
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            Navigator.pushNamed(context, '/home_page_detail',arguments: countryName);
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
            children: [
              Icon(Icons.car_crash, size: 30),
              SizedBox(width: 12),
              Text(countryName, style: TextStyle(fontSize: 16)),
              Spacer(),
              Icon(Icons.arrow_forward, size: 30),
            ],
          ),
          )
        ),
      ),
    );
  }
}