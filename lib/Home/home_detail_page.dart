import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/common_header.dart';
import 'package:flutter_application_1/widgets/custom_segment.dart';
import 'package:flutter_application_1/widgets/custome_package.dart';

class HomePageDetail extends StatefulWidget {
  const HomePageDetail({super.key});

  @override
  State<HomePageDetail> createState() => _HomePageDetail();
}

class _HomePageDetail extends State<HomePageDetail> {
  String selectedCategory = 'Popular eSim';
  static const List<Map<String, String>> packages = [
    {'validity': '7 Days', 'data': '1 GB'},
    {'validity': '14 Days', 'data': '2 GB'},
    {'validity': '15 Days', 'data': '3 GB'},
    {'validity': '21 Days', 'data': '5 GB'},
    {'validity': '28 Days', 'data': '10 GB'},
    {'validity': '30 Days', 'data': '15 GB'},
    {'validity': '45 Days', 'data': '20 GB'},
    {'validity': '60 Days', 'data': '25 GB'},
    {'validity': '90 Days', 'data': '50 GB'},
    {'validity': '365 Days', 'data': 'Unlimited'},
  ];

  @override
  void dispose() {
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
    return CommonHeader(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 50, 15, 20),
        child: Column(
          children: [
            Row(
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back, color: Colors.white, size: 30),
                ),
                const Expanded(child: SizedBox()),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.abc, color: Colors.white, size: 35),
                    SizedBox(width: 15),
                    Text(
                      'India',
                      style: TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ],
                ),
                const Expanded(child: SizedBox()),
                IconButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {},
                  icon: Icon(Icons.card_travel, color: Colors.white, size: 30),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Search package',
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search),
                prefixIconColor: Colors.grey,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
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
                  child: Icon(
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
                      children: [
                        buildCustomItem('India'),
                        buildCustomItem('United Kingdom'),
                        buildCustomItem('UK'),
                        buildCustomItem('United Arab Emirates'),
                      ],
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

  Widget buildSegment() {
    return CustomeSegmnet(
      onCategorySelected: (category) {
        setState(() {
          selectedCategory = category;
        });
      },
    );
  }

  Widget buildPackage() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: packages.length,
      itemBuilder: (context, index) {
        return PackageView(
          title: packages[index]['Validity']!,
          value: packages[index]['data']!,
        );
      },
    );
  }

  Widget buildBottomView() {
    return Column(
      children: [
        buildSegment(),
        // SizedBox(height: 15),
        Expanded(child: buildPackage()),
      ],
    );
  }

  Widget buildCustomItem(String item) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.amber, width: 1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(item, style: TextStyle(color: Colors.black)),
    );
  }
}
