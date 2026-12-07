import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/widgets/custom_header.dart';

class PackageAdd extends StatefulWidget {
  const PackageAdd({super.key});

  @override
  State<PackageAdd> createState() => _PackageAdd();
}

class _PackageAdd extends State<PackageAdd> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [buildCustomHeader()]));
  }

  Widget buildCustomHeader() {
    return CustomHeader(
      child: Padding(
        padding: EdgeInsets.fromLTRB(15, 50, 15, 20),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back, size: 30, color: Colors.white),
            ),
            Spacer(),
            Row(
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
            Spacer(),
            Icon(Icons.car_crash_outlined, size: 30, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget buildBottomView() {
    return Container(
      child: Card(child: Column(children: [
            
          ],
        )),
    );
  }
}
