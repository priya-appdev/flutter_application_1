import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/widgets/custom_header.dart';
import 'package:flutter_application_1/common/widgets/custom_segment.dart';
import 'package:flutter_application_1/common/widgets/custome_package.dart';
import 'package:flutter_application_1/common/widgets/custome_item.dart';

class HomePageDetail extends StatefulWidget {
  final String countryName;
  const HomePageDetail({required this.countryName, super.key});

  @override
  State<HomePageDetail> createState() => _HomePageDetail();
}

class _HomePageDetail extends State<HomePageDetail> {
  final TextEditingController searchText = TextEditingController();

  String selectedCategory = 'Popular eSim';

  static const List<String> countryList = [
    'India',
    'United Kingdom',
    'UK',
    'United Arab Emirates',
  ];
  static const Map<String, List<Map<String, String>>> categoryPackages = {
    'Popular eSim': [
      {'price': '100', 'validity': '7 Days', 'data': '1 GB'},
      {'price': '150', 'validity': '14 Days', 'data': '2 GB'},
      {'price': '160', 'validity': '15 Days', 'data': '3 GB'},
    ],
    'Regional eSim': [
      {'price': '110', 'validity': '7 Days', 'data': '5 GB'},
      {'price': '120', 'validity': '15 Days', 'data': '10 GB'},
      {'price': '130', 'validity': '30 Days', 'data': '20 GB'},
    ],
    'Global eSim': [
      {'price': '170', 'validity': '14 Days', 'data': '3 GB'},
      {'price': '180', 'validity': '30 Days', 'data': '10 GB'},
      {'price': '190', 'validity': '60 Days', 'data': '20 GB'},
    ],
  };

  @override
  void dispose() {
    searchText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(),
          Expanded(child: buildBottomView()),
        ],
      ),
    );
  }

  Widget buildHeader() {
    return CustomHeader(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 50, 15, 20),
        child: Column(
          children: [
            Row(
              children: [
                Transform.translate(
                  offset: const Offset(-10, 0),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 30,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.abc, color: Colors.white, size: 35),
                    SizedBox(width: 15),
                    Text(
                      widget.countryName,
                      style: TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.card_travel,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: searchText,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Search package',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () {},
                  child: const Icon(
                    Icons.cast_rounded,
                    color: Colors.amber,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: countryList
                          .map((country) => CustomeItem(title: country))
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBottomView() {
    return Column(
      children: [
        CustomeSegmnet(onCategorySelected: updateCategory),
        Expanded(child: buildPackage()),
      ],
    );
  }

  Widget buildPackage() {
    final packageName = categoryPackages[selectedCategory] ?? [];
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: packageName.length,
      itemBuilder: (context, index) {
        final package = packageName[index];
        return PackageView(
          validity: package['validity']!,
          data: package['data']!,
          price: package['price']!,
        );
      },
    );
  }

  void updateCategory(String category) {
    log('selected category $selectedCategory');
    //if (selectedCategory == category) return;
    setState(() {
      selectedCategory = category;
    });
  }
}
