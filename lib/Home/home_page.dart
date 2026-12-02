import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/custom_segment.dart';
import 'package:flutter_application_1/widgets/custom_countrylist.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String selectedCategory = 'Popular eSim';
  String searchText = '';

  final TextEditingController searchValue = TextEditingController();
  final List<String> popularNameList = const [
    'India',
    'Germany',
    'Canada',
    'Italy',
    'Paris',
    'France',
    'Greece',
    'Algeria',
    'America',
    'London',
    'Dubai',
  ];

  final List<String> regionalNameList = const [
    'Algeria',
    'America',
    'London',
    'Dubai',
  ];

  final List<String> globalNameList = const ['Algeria', 'America'];

  @override
  void dispose() {
    searchValue.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(),
          const SizedBox(height: 20),
          Expanded(child: buildBottomView()),
        ],
      ),
    );
  }

  Widget buildBottomView() {
    return Column(
      children: [
        CustomeSegmnet(
          onCategorySelected: (category) {
            setState(() {
              selectedCategory = category;
            });
          },
        ),
        // SizedBox(height: 10),
        Expanded(child: _buildListForHome()),
      ],
    );
  }

  Widget _buildListForHome() {
    final List<String> countryList = selectedCategory == 'Popular eSim' 
    ? popularNameList 
    : selectedCategory == "Regional eSim" 
    ? regionalNameList 
    : globalNameList;
    
    final query = searchText.trim().toLowerCase();
    final List<String> filterContries = countryList.where((country) {
      return country.toLowerCase().contains(query);
    }).toList();

    if (filterContries.isNotEmpty) {
      return ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: filterContries.length,
        itemBuilder: (context, index) {
          return CustomCountrylist(countryName: filterContries[index]);
        },
      );
    } else {
      return const Center(
        child: Text(
          'No country found',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }
  }

  Widget buildHeader() {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      height: screenHeight * 0.25,
      color: Colors.black,
      child: Padding(
        padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning!",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Text(
                  'Hello,Priya',
                  style: TextStyle(color: Colors.yellow, fontSize: 18),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      child: const Padding(
                        padding: EdgeInsets.only(right: 15),
                        child: Icon(
                          Icons.notification_add,
                          color: Colors.white,
                        ),
                      ),
                      onTap: () {},
                    ),
                    InkWell(
                      child: const Padding(
                        padding: EdgeInsets.zero,
                        child: Icon(Icons.card_travel, color: Colors.white),
                      ),
                      onTap: () {},
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TextField(
                  controller: searchValue,

                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Search All Countries',
                    hintStyle: const TextStyle(color: Colors.grey),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                    // List<String> filterContries = countryList.where((country) {
                    //   return country.toLowerCase().contains(
                    //     searchText.toLowerCase(),
                    //   );
                    // }).toList();

                    // if (filterContries.isEmpty && value.trim().isNotEmpty) {
                    //   showDialog(
                    //     context: context,
                    //     builder: (context) {
                    //       return AlertDialog(
                    //         title: const Text('No Country Found'),
                    //         content: const Text(
                    //           'Please try another country name.',
                    //         ),
                    //         actions: [
                    //           TextButton(
                    //             onPressed: () {
                    //               Navigator.pop(context);
                    //             },
                    //             child: const Text('OK'),
                    //           ),
                    //         ],
                    //       );
                    //     },
                    //   );
                    // }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
