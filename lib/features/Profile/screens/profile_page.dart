import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/widgets/custom_header.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePage();
}

class _ProfilePage extends State<ProfilePage> {
  static final List<Map<String, String>> itemList = [
    {'title': 'Profile', 'icon': 'person', 'route': '/updateprofile'},
    {'title': 'Orders', 'icon': 'person', 'route': '/orders'},
    {'title': 'Esim', 'icon': 'person', 'route': '/esimPageList'},
    {'title': 'Contact us', 'icon': 'person', 'route': '/contactus'},
    {'title': 'Privacy policy', 'icon': 'person', 'route': '/privacypolicy'},
    {'title': 'Terms & Condition', 'icon': 'person', 'route': '/terms'},
    {'title': 'Logout', 'icon': 'person', 'route': '/login'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            child: Padding(
              padding: EdgeInsets.fromLTRB(15, 70, 15, 20),
              child: Center(
                child: Text(
                  'Profile',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),
          SizedBox(height: 15),
          Expanded(child: buildProfile()),
        ],
      ),
    );
  }

  Widget buildProfile() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: itemList.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.pushNamed(context, itemList[index]['route']!);
          },
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
                child: Row(
                  children: [
                    Icon(Icons.email),
                    SizedBox(width: 18),
                    Text(
                      itemList[index]['title']!,
                      style: TextStyle(fontSize: 17, color: Colors.black),
                    ),
                  ],
                ),
              ),
              // SizedBox(height: 15),
              Divider(height: 1, color: const Color.fromARGB(255, 97, 95, 95)),
            ],
          ),
        );
      },
    );
  }
}
