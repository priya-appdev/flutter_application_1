import 'dart:developer';

import 'package:flutter/material.dart';

class CustomeSegmnet extends StatefulWidget {
  const CustomeSegmnet({super.key, required this.onCategorySelected});
  final ValueChanged<String> onCategorySelected;
  @override
  State<CustomeSegmnet> createState() => _CustomSegment();
}

class _CustomSegment extends State<CustomeSegmnet> {
  String selectedCategory = 'Popular eSim';

  static const List<String> categories = [
    'Popular eSim',
    'Regional eSim',
    'Global eSim',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 60,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: categories.map(buildCategoryItem).toList(),
      ),
    );
  }

  Widget buildCategoryItem(String category){
      final isSelected = selectedCategory == category;
        log('selectedCategory, $selectedCategory');
        log('category $category');
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedCategory = category;
                });
                widget.onCategorySelected(selectedCategory);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.amber : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                alignment: Alignment.center,
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey,
                    fontSize: 15,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                // padding: const,
              ),
            ),
          );
  }
}
