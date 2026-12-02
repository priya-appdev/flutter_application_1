import 'package:flutter/material.dart';

class CustomeSegmnet extends StatefulWidget{


 const CustomeSegmnet({
  super.key,
  required this.onCategorySelected
  });
final ValueChanged<String> onCategorySelected;
 @override
 State<CustomeSegmnet> createState() => _CustomSegment();

}

class _CustomSegment extends State<CustomeSegmnet>{

  
  String selectedCategory = 'Popular eSim';
  
  static const List<String> categories = [
    'Popular eSim',
    'Regional eSim',
    'Global eSim'
  ];
  

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Container(
      // width: double.infinity,
      height: 60,
      padding: EdgeInsets.all(6),
      
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(30)
       
      ),

      child: Row(
        children: categories.map((category){
          final isSelected = selectedCategory == category;

          return Expanded(
            child: GestureDetector(
              onTap: (){
                setState(() {
                  selectedCategory = category;
                });
                widget.onCategorySelected(category);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.amber : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                alignment: Alignment.center,
                child: Text(category,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey, 
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
                  
                ),
                ),
                // padding: const,
              )
            )
          );
        }).toList()
      ),
    ) ,
    );
  }
}